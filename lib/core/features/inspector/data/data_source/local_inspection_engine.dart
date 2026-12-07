import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../../vault/data/model/vault_models.dart';
import '../model/inspection_models.dart';

/// RFC 3492 Punycode decoder and Unicode script inspection helpers.
class PunycodeDecoder {
  static const int _base = 36;
  static const int _tMin = 1;
  static const int _tMax = 26;
  static const int _skew = 38;
  static const int _damp = 700;
  static const int _initialBias = 72;
  static const int _initialN = 128;
  static const String _delimiter = '-';

  static String decodeDomain(String host) {
    if (!host.toLowerCase().contains('xn--')) return host;
    return host
        .split('.')
        .map((label) {
          if (label.toLowerCase().startsWith('xn--')) {
            return _decodeLabel(label.substring(4)) ?? label;
          }
          return label;
        })
        .join('.');
  }

  static bool hasMixedConfusableScripts(String unicodeHost) {
    var hasLatin = false;
    var hasCyrillic = false;
    var hasGreek = false;

    for (final rune in unicodeHost.runes) {
      if ((rune >= 0x0041 && rune <= 0x005A) ||
          (rune >= 0x0061 && rune <= 0x007A)) {
        hasLatin = true;
      } else if (rune >= 0x0400 && rune <= 0x04FF) {
        hasCyrillic = true;
      } else if (rune >= 0x0370 && rune <= 0x03FF) {
        hasGreek = true;
      }
    }

    final scriptCount =
        (hasLatin ? 1 : 0) + (hasCyrillic ? 1 : 0) + (hasGreek ? 1 : 0);
    return scriptCount > 1;
  }

  static bool containsNonAscii(String unicodeHost) {
    return unicodeHost.runes.any((r) => r > 0x7F);
  }

  static String? _decodeLabel(String input) {
    final output = <int>[];
    var n = _initialN;
    var i = 0;
    var bias = _initialBias;

    final basicEnd = input.lastIndexOf(_delimiter);
    var consumeIndex = 0;
    if (basicEnd > 0) {
      for (var j = 0; j < basicEnd; j++) {
        final code = input.codeUnitAt(j);
        if (code >= 0x80) return null;
        output.add(code);
      }
      consumeIndex = basicEnd + 1;
    }

    while (consumeIndex < input.length) {
      final oldI = i;
      var w = 1;
      for (var k = _base; ; k += _base) {
        if (consumeIndex >= input.length) return null;
        final digit = _decodeDigit(input.codeUnitAt(consumeIndex++));
        if (digit < 0) return null;
        i += digit * w;
        final t = k <= bias
            ? _tMin
            : (k >= bias + _tMax ? _tMax : k - bias);
        if (digit < t) break;
        w *= _base - t;
      }
      final len = output.length + 1;
      bias = _adapt(i - oldI, len, oldI == 0);
      n += i ~/ len;
      i %= len;
      output.insert(i, n);
      i++;
    }

    return String.fromCharCodes(output);
  }

  static int _decodeDigit(int cp) {
    if (cp >= 0x30 && cp <= 0x39) return cp - 0x30 + 26;
    if (cp >= 0x41 && cp <= 0x5A) return cp - 0x41;
    if (cp >= 0x61 && cp <= 0x7A) return cp - 0x61;
    return -1;
  }

  static int _adapt(int delta, int numPoints, bool firstTime) {
    var d = firstTime ? delta ~/ _damp : delta >> 1;
    d += d ~/ numPoints;
    var k = 0;
    while (d > ((_base - _tMin) * _tMax) ~/ 2) {
      d ~/= _base - _tMin;
      k += _base;
    }
    return k + (((_base - _tMin + 1) * d) ~/ (d + _skew));
  }
}

/// Pure-local, zero-network URL structural and obfuscation parser.
class UrlParser {
  static final RegExp _ipv4Regex = RegExp(
    r'^(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)(?:\.(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)){3}$',
  );
  static final RegExp _hexOrIntIpRegex = RegExp(
    r'^(?:0x[0-9a-fA-F]+|\d{7,10}|0[0-7]+(?:\.0[0-7]+){3})$',
  );
  static final RegExp _doubleEncodingRegex = RegExp(r'%25[0-9a-fA-F]{2}');

  static ParsedUrl parse(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return const ParsedUrl(
        rawUrl: '',
        isValid: false,
        errorMessage: 'No URL was provided.',
      );
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return ParsedUrl(
        rawUrl: trimmed,
        isValid: false,
        errorMessage: 'Malformed URL or missing http/https host.',
      );
    }

    final scheme = uri.scheme.toLowerCase();
    if (scheme != 'http' && scheme != 'https') {
      return ParsedUrl(
        rawUrl: trimmed,
        isValid: false,
        scheme: scheme,
        errorMessage:
            'Unsupported scheme "$scheme". Only http and https are supported.',
      );
    }

    final host = uri.host;
    final isPunycode = host.toLowerCase().contains('xn--');
    final decodedHost = PunycodeDecoder.decodeDomain(host);
    final hasNonAscii = PunycodeDecoder.containsNonAscii(decodedHost);
    final hasMixedScript = PunycodeDecoder.hasMixedConfusableScripts(
      decodedHost,
    );
    final isIp = _isIpLiteral(host);
    final hasDoubleEnc = _doubleEncodingRegex.hasMatch(trimmed);

    final params = <QueryParam>[];
    if (uri.hasQuery) {
      for (final segment in uri.query.split('&')) {
        if (segment.isEmpty) continue;
        final eqIndex = segment.indexOf('=');
        if (eqIndex == -1) {
          params.add(QueryParam(key: _safeDecode(segment), value: ''));
        } else {
          params.add(
            QueryParam(
              key: _safeDecode(segment.substring(0, eqIndex)),
              value: _safeDecode(segment.substring(eqIndex + 1)),
            ),
          );
        }
      }
    }

    return ParsedUrl(
      rawUrl: trimmed,
      isValid: true,
      scheme: scheme,
      userInfo: uri.userInfo,
      host: host,
      decodedHost: decodedHost,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
      queryParams: params,
      fragment: uri.fragment,
      isIpLiteral: isIp,
      isPunycode: isPunycode,
      hasMixedScriptHomograph: hasMixedScript,
      hasNonAsciiHost: hasNonAscii,
      hasDoubleEncoding: hasDoubleEnc,
    );
  }

  static bool _isIpLiteral(String host) {
    if (host.contains(':')) return true;
    if (_ipv4Regex.hasMatch(host)) return true;
    if (_hexOrIntIpRegex.hasMatch(host)) return true;
    return false;
  }

  static String _safeDecode(String value) {
    try {
      return Uri.decodeQueryComponent(value);
    } catch (_) {
      return value;
    }
  }
}

/// Zero-network extractor for known redirect-wrapper URLs.
class WrapperUnwrapper {
  static const int _maxDepth = 3;

  static WrapperUnwrapResult unwrap(String rawUrl) {
    var current = rawUrl.trim();
    final wrappers = <String>[];

    for (var depth = 0; depth < _maxDepth; depth++) {
      final uri = Uri.tryParse(current);
      if (uri == null || !uri.hasScheme || uri.host.isEmpty) break;

      final match = _extractWrappedTarget(uri);
      if (match == null) break;

      final (wrapperName, targetUrl) = match;
      if (targetUrl == current) break;
      wrappers.add(wrapperName);
      current = targetUrl;
    }

    return WrapperUnwrapResult(
      originalUrl: rawUrl,
      unwrappedUrl: current,
      wasUnwrapped: wrappers.isNotEmpty,
      wrapperNames: wrappers,
    );
  }

  static (String, String)? _extractWrappedTarget(Uri uri) {
    final host = uri.host.toLowerCase();
    final path = uri.path.toLowerCase();
    final params = uri.queryParameters;

    if ((host == 'google.com' ||
            host.startsWith('www.google.') ||
            host.startsWith('google.')) &&
        path == '/url') {
      final candidate = params['q'] ?? params['url'];
      if (_isHttpUrl(candidate)) return ('Google Redirect', candidate!);
    }

    if (host == 'l.facebook.com' ||
        host == 'lm.facebook.com' ||
        host == 'l.instagram.com') {
      final candidate = params['u'];
      if (_isHttpUrl(candidate)) return ('Meta Link Shim', candidate!);
    }

    if (host.endsWith('.safelinks.protection.outlook.com')) {
      final candidate = params['url'];
      if (_isHttpUrl(candidate)) return ('Microsoft SafeLinks', candidate!);
    }

    if (host == 'out.reddit.com') {
      final candidate = params['url'];
      if (_isHttpUrl(candidate)) return ('Reddit Outbound', candidate!);
    }

    if ((host == 'youtube.com' || host == 'www.youtube.com') &&
        path == '/redirect') {
      final candidate = params['q'];
      if (_isHttpUrl(candidate)) return ('YouTube Redirect', candidate!);
    }

    for (final key in const [
      'redirect',
      'redirect_uri',
      'target',
      'dest',
      'destination',
    ]) {
      final candidate = params[key];
      if (_isHttpUrl(candidate)) return ('Redirect Param ($key)', candidate!);
    }

    return null;
  }

  static bool _isHttpUrl(String? value) {
    if (value == null || value.isEmpty) return false;
    final uri = Uri.tryParse(value.trim());
    if (uri == null) return false;
    final scheme = uri.scheme.toLowerCase();
    return (scheme == 'http' || scheme == 'https') && uri.host.isNotEmpty;
  }
}

class ClearUrlsProviderRule {
  ClearUrlsProviderRule({
    required this.name,
    required this.urlPattern,
    required this.paramRules,
  });

  final String name;
  final RegExp urlPattern;
  final List<RegExp> paramRules;
}

class LocalRulesConfig {
  const LocalRulesConfig({
    this.shortenerDomains = const {},
    this.trackingDomains = const {},
    this.suspiciousTlds = const {},
    this.suspiciousPathKeywords = const [],
  });

  final Set<String> shortenerDomains;
  final Set<String> trackingDomains;
  final Set<String> suspiciousTlds;
  final List<String> suspiciousPathKeywords;

  factory LocalRulesConfig.fromJsonString(String jsonStr) {
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;
    Set<String> toLowerSet(String key) {
      final list = (map[key] as List<dynamic>?) ?? const [];
      return list.map((e) => e.toString().toLowerCase()).toSet();
    }

    final keywords =
        ((map['suspiciousPathKeywords'] as List<dynamic>?) ?? const [])
            .map((e) => e.toString().toLowerCase())
            .toList();

    return LocalRulesConfig(
      shortenerDomains: toLowerSet('shortenerDomains'),
      trackingDomains: toLowerSet('trackingDomains'),
      suspiciousTlds: toLowerSet('suspiciousTlds'),
      suspiciousPathKeywords: keywords,
    );
  }
}

class UrlCleaner {
  UrlCleaner({
    required this.providers,
    required this.localRules,
  });

  final List<ClearUrlsProviderRule> providers;
  final LocalRulesConfig localRules;

  static Future<UrlCleaner> load({String? cachedClearUrlsJson}) async {
    final clearUrlsJson =
        cachedClearUrlsJson ??
        await rootBundle.loadString('assets/rulesets/clearurls.min.json');
    final localRulesJson = await rootBundle.loadString(
      'assets/rulesets/local_rules.json',
    );
    return UrlCleaner.fromJsonStrings(
      clearUrlsJson: clearUrlsJson,
      localRulesJson: localRulesJson,
    );
  }

  factory UrlCleaner.fromJsonStrings({
    required String clearUrlsJson,
    required String localRulesJson,
  }) {
    final decoded = jsonDecode(clearUrlsJson) as Map<String, dynamic>;
    final providersMap =
        (decoded['providers'] as Map<String, dynamic>?) ?? const {};
    final providers = <ClearUrlsProviderRule>[];

    for (final entry in providersMap.entries) {
      final data = entry.value as Map<String, dynamic>;
      final patternStr = data['urlPattern'] as String?;
      if (patternStr == null || patternStr.isEmpty) continue;

      final rawParamPatterns = <String>[
        ...((data['rules'] as List<dynamic>?) ?? const []).map(
          (e) => e.toString(),
        ),
        ...((data['referralMarketing'] as List<dynamic>?) ?? const []).map(
          (e) => e.toString(),
        ),
      ];

      final paramRegexes = rawParamPatterns
          .map((p) => RegExp('^$p\$', caseSensitive: false))
          .toList();

      providers.add(
        ClearUrlsProviderRule(
          name: entry.key,
          urlPattern: RegExp(patternStr, caseSensitive: false),
          paramRules: paramRegexes,
        ),
      );
    }

    return UrlCleaner(
      providers: providers,
      localRules: LocalRulesConfig.fromJsonString(localRulesJson),
    );
  }

  UrlDiffResult process(ParsedUrl parsed, {bool applyClearUrls = true}) {
    if (!parsed.isValid) {
      return UrlDiffResult(
        originalUrl: parsed.rawUrl,
        cleanedUrl: parsed.rawUrl,
      );
    }

    final hostLower = parsed.host.toLowerCase();
    final isShortener = _matchesDomainOrSubdomain(
      hostLower,
      localRules.shortenerDomains,
    );
    final isTracker = _matchesDomainOrSubdomain(
      hostLower,
      localRules.trackingDomains,
    );

    final tld = hostLower.contains('.') ? hostLower.split('.').last : '';
    final suspiciousTld =
        localRules.suspiciousTlds.contains(tld) ? tld : null;

    final pathAndQueryLower =
        '${parsed.path}?${parsed.queryParams.map((p) => '${p.key}=${p.value}').join('&')}'
            .toLowerCase();
    final matchedKeywords = localRules.suspiciousPathKeywords
        .where((kw) => pathAndQueryLower.contains(kw))
        .toList();

    if (!applyClearUrls || parsed.queryParams.isEmpty) {
      return UrlDiffResult(
        originalUrl: parsed.rawUrl,
        cleanedUrl: parsed.rawUrl,
        isShortener: isShortener,
        isKnownTrackerDomain: isTracker,
        matchedSuspiciousTld: suspiciousTld,
        matchedKeywords: matchedKeywords,
      );
    }

    final matchingProviders = providers
        .where((p) => p.urlPattern.hasMatch(parsed.rawUrl))
        .toList();

    final keptParams = <QueryParam>[];
    final removedParams = <QueryParam>[];
    final triggeredProviders = <String>{};

    for (final param in parsed.queryParams) {
      String? matchedProviderName;
      for (final provider in matchingProviders) {
        if (provider.paramRules.any((r) => r.hasMatch(param.key))) {
          matchedProviderName = provider.name;
          break;
        }
      }
      if (matchedProviderName != null) {
        removedParams.add(param);
        triggeredProviders.add(matchedProviderName);
      } else {
        keptParams.add(param);
      }
    }

    final cleanedUrl = removedParams.isEmpty
        ? parsed.rawUrl
        : _rebuildUrl(parsed.rawUrl, keptParams);

    return UrlDiffResult(
      originalUrl: parsed.rawUrl,
      cleanedUrl: cleanedUrl,
      removedParams: removedParams,
      matchedProviders: triggeredProviders.toList(),
      isShortener: isShortener,
      isKnownTrackerDomain: isTracker,
      matchedSuspiciousTld: suspiciousTld,
      matchedKeywords: matchedKeywords,
    );
  }

  static bool _matchesDomainOrSubdomain(String host, Set<String> domains) {
    if (domains.contains(host)) return true;
    for (final d in domains) {
      if (host.endsWith('.$d')) return true;
    }
    return false;
  }

  static String _rebuildUrl(String rawUrl, List<QueryParam> keptParams) {
    final uri = Uri.parse(rawUrl);
    if (keptParams.isEmpty) {
      return uri.replace(query: null).toString().replaceAll(RegExp(r'\?$'), '');
    }
    final encodedQuery = keptParams
        .map(
          (p) => p.value.isEmpty
              ? Uri.encodeQueryComponent(p.key)
              : '${Uri.encodeQueryComponent(p.key)}=${Uri.encodeQueryComponent(p.value)}',
        )
        .join('&');
    final qIdx = rawUrl.indexOf('?');
    final hashIdx = rawUrl.indexOf('#');
    final base = qIdx != -1
        ? rawUrl.substring(0, qIdx)
        : (hashIdx != -1 ? rawUrl.substring(0, hashIdx) : rawUrl);
    final fragment = hashIdx != -1 ? rawUrl.substring(hashIdx) : '';
    return '$base?$encodedQuery$fragment';
  }
}

class CustomRulesEngine {
  static List<String> evaluate({
    required String url,
    required String host,
    required List<CustomRule> rules,
  }) {
    final matches = <String>[];
    final hostLower = host.toLowerCase();

    for (final rule in rules) {
      if (!rule.enabled || rule.pattern.trim().isEmpty) continue;
      if (rule.isRegex) {
        try {
          final regex = RegExp(rule.pattern, caseSensitive: false);
          if (regex.hasMatch(url)) {
            matches.add('${rule.name} (regex: ${rule.pattern})');
          }
        } catch (_) {}
      } else {
        final target = rule.pattern.trim().toLowerCase();
        if (hostLower == target || hostLower.endsWith('.$target')) {
          matches.add('${rule.name} (host: $target)');
        }
      }
    }
    return matches;
  }
}

class AutomationMatcher {
  static DomainAutomation? match(
    String host,
    List<DomainAutomation> automations,
  ) {
    final hostLower = host.toLowerCase();
    for (final a in automations) {
      if (!a.enabled || a.domain.trim().isEmpty) continue;
      final d = a.domain.trim().toLowerCase();
      if (hostLower == d || hostLower.endsWith('.$d')) {
        return a;
      }
    }
    return null;
  }
}

class RiskEvaluator {
  static RiskAssessment evaluate({
    required ParsedUrl parsed,
    required UrlDiffResult diff,
    NetworkRiskSignals? networkSignals,
    List<String> unwrappedWrappers = const [],
    List<String> customRuleMatches = const [],
    bool blockedByAutomation = false,
    int virusTotalDetections = 0,
  }) {
    final evidences = <RiskEvidence>[];

    if (blockedByAutomation) {
      evidences.add(
        const RiskEvidence(
          title: 'Blocked by domain automation',
          detail:
              'This domain matches one of your per-domain block automations.',
          severity: RiskLevel.critical,
        ),
      );
    }

    if (virusTotalDetections > 0) {
      evidences.add(
        RiskEvidence(
          title: 'VirusTotal detections ($virusTotalDetections)',
          detail:
              '$virusTotalDetections security vendor(s) flagged this URL as malicious or suspicious.',
          severity: virusTotalDetections >= 3
              ? RiskLevel.critical
              : RiskLevel.high,
        ),
      );
    }

    if (unwrappedWrappers.isNotEmpty) {
      evidences.add(
        RiskEvidence(
          title: 'Redirect wrapper unwrapped',
          detail: 'Extracted target from: ${unwrappedWrappers.join(' -> ')}.',
          severity: RiskLevel.low,
        ),
      );
    }

    for (final match in customRuleMatches) {
      evidences.add(
        RiskEvidence(
          title: 'Custom rule matched',
          detail: match,
          severity: RiskLevel.high,
        ),
      );
    }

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
              'Contains "${parsed.userInfo}@" before the host, which can disguise the real destination domain.',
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
            detail: 'Destination redirect behavior exceeded safe bounds.',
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
