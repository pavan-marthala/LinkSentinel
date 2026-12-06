import 'punycode.dart';

/// Represents a single query parameter key-value pair.
class QueryParam {
  const QueryParam({required this.key, required this.value});

  final String key;
  final String value;
}

/// Structural and obfuscation analysis result for a URL (zero network).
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
        errorMessage: 'Unsupported scheme "$scheme". Only http and https are supported.',
      );
    }

    final host = uri.host;
    final isPunycode = host.toLowerCase().contains('xn--');
    final decodedHost = PunycodeDecoder.decodeDomain(host);
    final hasNonAscii = PunycodeDecoder.containsNonAscii(decodedHost);
    final hasMixedScript = PunycodeDecoder.hasMixedConfusableScripts(decodedHost);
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
    if (host.contains(':')) return true; // IPv6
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
