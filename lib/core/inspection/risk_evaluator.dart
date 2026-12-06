import 'url_cleaner.dart';
import 'url_parser.dart';

enum RiskLevel { low, medium, high, critical }

class RiskEvidence {
  const RiskEvidence({
    required this.title,
    required this.detail,
    required this.severity,
  });

  final String title;
  final String detail;
  final RiskLevel severity;
}

class RiskAssessment {
  const RiskAssessment({
    required this.level,
    required this.summary,
    required this.evidences,
  });

  final RiskLevel level;
  final String summary;
  final List<RiskEvidence> evidences;
}

/// Optional network-derived risk signals passed into [RiskEvaluator].
class NetworkRiskSignals {
  const NetworkRiskSignals({
    this.hasTlsError = false,
    this.tlsErrorDetail,
    this.exceededRedirectLimit = false,
    this.hasRedirectLoop = false,
    this.isNonHtmlDownload = false,
    this.contentType,
  });

  final bool hasTlsError;
  final String? tlsErrorDetail;
  final bool exceededRedirectLimit;
  final bool hasRedirectLoop;
  final bool isNonHtmlDownload;
  final String? contentType;
}

/// Computes an evidence-based categorical risk level without claiming absolute safety.
class RiskEvaluator {
  static RiskAssessment evaluate({
    required ParsedUrl parsed,
    required UrlDiffResult diff,
    NetworkRiskSignals? networkSignals,
  }) {
    final evidences = <RiskEvidence>[];

    if (!parsed.isValid) {
      evidences.add(
        RiskEvidence(
          title: 'Invalid or unsupported URL',
          detail: parsed.errorMessage ?? 'Could not parse URL.',
          severity: RiskLevel.high,
        ),
      );
      return RiskAssessment(
        level: RiskLevel.high,
        summary: 'URL could not be safely parsed.',
        evidences: evidences,
      );
    }

    if (parsed.hasMixedScriptHomograph) {
      evidences.add(
        RiskEvidence(
          title: 'Mixed-script homograph indicator',
          detail:
              'Domain "${parsed.decodedHost}" mixes multiple character scripts, a common lookalike spoofing technique.',
          severity: RiskLevel.critical,
        ),
      );
    } else if (parsed.isPunycode || parsed.hasNonAsciiHost) {
      evidences.add(
        RiskEvidence(
          title: 'Internationalized domain (IDN / Punycode)',
          detail:
              'ASCII "${parsed.host}" decodes to "${parsed.decodedHost}". Verify the domain spelling carefully.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (parsed.hasUserInfo) {
      evidences.add(
        RiskEvidence(
          title: 'Embedded credentials in URL',
          detail:
              'Contains "${parsed.userInfo}@" before the host, which can be used to disguise the real destination domain.',
          severity: RiskLevel.high,
        ),
      );
    }

    if (parsed.isIpLiteral) {
      evidences.add(
        RiskEvidence(
          title: 'Direct IP-address host',
          detail:
              'Uses IP host "${parsed.host}" instead of a registered domain name.',
          severity: RiskLevel.high,
        ),
      );
    }

    if (parsed.isHttp) {
      evidences.add(
        const RiskEvidence(
          title: 'Unencrypted HTTP scheme',
          detail:
              'Traffic over http:// is unencrypted and vulnerable to interception.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (parsed.hasDoubleEncoding) {
      evidences.add(
        const RiskEvidence(
          title: 'Double percent-encoding detected',
          detail:
              'URL contains "%25xx" sequences that may obfuscate parameters or paths.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (diff.isKnownTrackerDomain) {
      evidences.add(
        RiskEvidence(
          title: 'Known tracking / redirector domain',
          detail: 'Host "${parsed.host}" matches the local tracking domain list.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (diff.isShortener) {
      evidences.add(
        RiskEvidence(
          title: 'URL shortener domain',
          detail:
              'Destination is hidden behind "${parsed.host}". Consider running Inspect Destination before opening.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (diff.matchedSuspiciousTld != null) {
      evidences.add(
        RiskEvidence(
          title: 'High-abuse TLD (.${diff.matchedSuspiciousTld})',
          detail:
              'Top-level domain ".${diff.matchedSuspiciousTld}" is frequently seen in phishing or spam campaigns.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (diff.matchedKeywords.isNotEmpty) {
      evidences.add(
        RiskEvidence(
          title: 'Sensitive credential/action keywords',
          detail:
              'Path or query contains: ${diff.matchedKeywords.join(', ')}.',
          severity: RiskLevel.medium,
        ),
      );
    }

    if (diff.removedParams.isNotEmpty) {
      evidences.add(
        RiskEvidence(
          title: 'Tracking parameters stripped (${diff.removedParams.length})',
          detail:
              'Removed: ${diff.removedParams.map((p) => p.key).join(', ')}.',
          severity: RiskLevel.low,
        ),
      );
    }

    if (networkSignals != null) {
      if (networkSignals.hasTlsError) {
        evidences.add(
          RiskEvidence(
            title: 'TLS certificate error',
            detail:
                networkSignals.tlsErrorDetail ??
                'Certificate validation failed or hostname mismatched.',
            severity: RiskLevel.critical,
          ),
        );
      }
      if (networkSignals.hasRedirectLoop ||
          networkSignals.exceededRedirectLimit) {
        evidences.add(
          RiskEvidence(
            title: networkSignals.hasRedirectLoop
                ? 'Redirect loop detected'
                : 'Excessive redirect chain',
            detail:
                'Destination redirect behavior exceeded safe bounds.',
            severity: RiskLevel.high,
          ),
        );
      }
      if (networkSignals.isNonHtmlDownload) {
        evidences.add(
          RiskEvidence(
            title: 'Direct file download detected',
            detail:
                'Server returned Content-Type "${networkSignals.contentType ?? 'unknown'}" instead of a web page.',
            severity: RiskLevel.high,
          ),
        );
      }
    }

    var highest = RiskLevel.low;
    for (final e in evidences) {
      if (e.severity.index > highest.index) {
        highest = e.severity;
      }
    }

    final summary = switch (highest) {
      RiskLevel.low => evidences.isEmpty
          ? 'No local risk signals detected. This does not guarantee the destination is safe.'
          : 'Minor tracking signals found; no high-risk indicators detected locally.',
      RiskLevel.medium =>
        'Moderate caution advised based on ${evidences.length} observed signal(s).',
      RiskLevel.high =>
        'High-risk URL indicators detected. Inspect carefully before opening.',
      RiskLevel.critical =>
        'Critical spoofing or security failure detected. Do not trust blindly.',
    };

    return RiskAssessment(
      level: highest,
      summary: summary,
      evidences: evidences,
    );
  }
}
