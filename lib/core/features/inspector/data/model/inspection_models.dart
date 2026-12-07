import 'dart:typed_data';

class HandoffTarget {
  const HandoffTarget({
    required this.label,
    required this.packageName,
    required this.activityName,
    required this.isBrowser,
    this.iconBytes,
  });

  final String label;
  final String packageName;
  final String activityName;
  final bool isBrowser;
  final Uint8List? iconBytes;

  factory HandoffTarget.fromMap(Map<dynamic, dynamic> map) {
    final rawIcon = map['iconBytes'];
    return HandoffTarget(
      label: (map['label'] as String?) ?? '',
      packageName: (map['packageName'] as String?) ?? '',
      activityName: (map['activityName'] as String?) ?? '',
      isBrowser: (map['isBrowser'] as bool?) ?? true,
      iconBytes: rawIcon is Uint8List ? rawIcon : null,
    );
  }
}

class QueryParam {
  const QueryParam({required this.key, required this.value});

  final String key;
  final String value;
}

class ParsedUrl {
  const ParsedUrl({
    required this.rawUrl,
    required this.isValid,
    this.errorMessage,
    this.scheme = '',
    this.userInfo = '',
    this.host = '',
    this.decodedHost = '',
    this.port,
    this.path = '',
    this.queryParams = const [],
    this.fragment = '',
    this.isIpLiteral = false,
    this.isPunycode = false,
    this.hasMixedScriptHomograph = false,
    this.hasNonAsciiHost = false,
    this.hasDoubleEncoding = false,
  });

  final String rawUrl;
  final bool isValid;
  final String? errorMessage;
  final String scheme;
  final String userInfo;
  final String host;
  final String decodedHost;
  final int? port;
  final String path;
  final List<QueryParam> queryParams;
  final String fragment;
  final bool isIpLiteral;
  final bool isPunycode;
  final bool hasMixedScriptHomograph;
  final bool hasNonAsciiHost;
  final bool hasDoubleEncoding;

  bool get hasUserInfo => userInfo.isNotEmpty;
  bool get isHttp => scheme == 'http';
  bool get isHttps => scheme == 'https';
}

class WrapperUnwrapResult {
  const WrapperUnwrapResult({
    required this.originalUrl,
    required this.unwrappedUrl,
    this.wasUnwrapped = false,
    this.wrapperNames = const [],
  });

  final String originalUrl;
  final String unwrappedUrl;
  final bool wasUnwrapped;
  final List<String> wrapperNames;
}

class UrlDiffResult {
  const UrlDiffResult({
    required this.originalUrl,
    required this.cleanedUrl,
    this.removedParams = const [],
    this.matchedProviders = const [],
    this.isShortener = false,
    this.isKnownTrackerDomain = false,
    this.matchedSuspiciousTld,
    this.matchedKeywords = const [],
  });

  final String originalUrl;
  final String cleanedUrl;
  final List<QueryParam> removedParams;
  final List<String> matchedProviders;
  final bool isShortener;
  final bool isKnownTrackerDomain;
  final String? matchedSuspiciousTld;
  final List<String> matchedKeywords;

  bool get wasModified => originalUrl != cleanedUrl && removedParams.isNotEmpty;
}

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

class RedirectHop {
  const RedirectHop({
    required this.url,
    required this.statusCode,
    this.locationHeader,
  });

  final String url;
  final int statusCode;
  final String? locationHeader;
}

class TlsSummary {
  const TlsSummary({
    required this.subject,
    required this.issuer,
    required this.startValidity,
    required this.endValidity,
  });

  final String subject;
  final String issuer;
  final DateTime startValidity;
  final DateTime endValidity;
}

class PageMetadata {
  const PageMetadata({
    this.title,
    this.description,
    this.canonicalUrl,
    this.ogTitle,
    this.ogDescription,
  });

  final String? title;
  final String? description;
  final String? canonicalUrl;
  final String? ogTitle;
  final String? ogDescription;
}

class PageResources {
  const PageResources({
    this.outboundLinks = const [],
    this.downloadableFiles = const [],
    this.emails = const [],
    this.phones = const [],
    this.jsonLdTypes = const [],
  });

  final List<String> outboundLinks;
  final List<String> downloadableFiles;
  final List<String> emails;
  final List<String> phones;
  final List<String> jsonLdTypes;

  bool get isEmpty =>
      outboundLinks.isEmpty &&
      downloadableFiles.isEmpty &&
      emails.isEmpty &&
      phones.isEmpty &&
      jsonLdTypes.isEmpty;
}

class NetworkInspectionResult {
  const NetworkInspectionResult({
    required this.initialUrl,
    required this.finalUrl,
    required this.hops,
    this.finalStatusCode,
    this.contentType,
    this.contentDisposition,
    this.isNonHtmlDownload = false,
    this.exceededRedirectLimit = false,
    this.hasRedirectLoop = false,
    this.hasTlsError = false,
    this.tlsErrorDetail,
    this.tlsSummary,
    this.resolvedIps = const [],
    this.metadata,
    this.resources,
    this.errorMessage,
  });

  final String initialUrl;
  final String finalUrl;
  final List<RedirectHop> hops;
  final int? finalStatusCode;
  final String? contentType;
  final String? contentDisposition;
  final bool isNonHtmlDownload;
  final bool exceededRedirectLimit;
  final bool hasRedirectLoop;
  final bool hasTlsError;
  final String? tlsErrorDetail;
  final TlsSummary? tlsSummary;
  final List<String> resolvedIps;
  final PageMetadata? metadata;
  final PageResources? resources;
  final String? errorMessage;

  NetworkRiskSignals toRiskSignals() {
    return NetworkRiskSignals(
      hasTlsError: hasTlsError,
      tlsErrorDetail: tlsErrorDetail,
      exceededRedirectLimit: exceededRedirectLimit,
      hasRedirectLoop: hasRedirectLoop,
      isNonHtmlDownload: isNonHtmlDownload,
      contentType: contentType,
    );
  }
}

class VirusTotalResult {
  const VirusTotalResult({
    this.malicious = 0,
    this.suspicious = 0,
    this.harmless = 0,
    this.undetected = 0,
    this.notFound = false,
    this.errorMessage,
  });

  final int malicious;
  final int suspicious;
  final int harmless;
  final int undetected;
  final bool notFound;
  final String? errorMessage;

  int get totalDetections => malicious + suspicious;
}
