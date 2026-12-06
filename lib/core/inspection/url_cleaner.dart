import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'url_parser.dart';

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

    final keywords = ((map['suspiciousPathKeywords'] as List<dynamic>?) ?? const [])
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

/// Offline ClearURLs parameter stripper and local host/pattern rules matcher.
class UrlCleaner {
  UrlCleaner({
    required this.providers,
    required this.localRules,
  });

  final List<ClearUrlsProviderRule> providers;
  final LocalRulesConfig localRules;

  static Future<UrlCleaner> loadFromAssets() async {
    final clearUrlsJson = await rootBundle.loadString(
      'assets/rulesets/clearurls.min.json',
    );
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

  UrlDiffResult process(
    ParsedUrl parsed, {
    bool applyClearUrls = true,
  }) {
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
    // Construct manually to avoid Uri.replace re-encoding issues.
    final qIdx = rawUrl.indexOf('?');
    final hashIdx = rawUrl.indexOf('#');
    final base = qIdx != -1
        ? rawUrl.substring(0, qIdx)
        : (hashIdx != -1 ? rawUrl.substring(0, hashIdx) : rawUrl);
    final fragment = hashIdx != -1 ? rawUrl.substring(hashIdx) : '';
    return '$base?$encodedQuery$fragment';
  }
}
