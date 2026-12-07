import 'package:injectable/injectable.dart';

import '../../../vault/data/model/vault_models.dart';
import '../../../vault/data/repository/vault_repository.dart';
import '../data_source/local_inspection_engine.dart';
import '../data_source/platform_bridge.dart';
import '../data_source/remote_inspection_source.dart';
import '../model/inspection_models.dart';

class LocalInspectionBundle {
  const LocalInspectionBundle({
    required this.activeUrl,
    required this.parsed,
    required this.diff,
    required this.risk,
    required this.useCleaned,
    required this.unwrappedWrappers,
    required this.customRuleMatches,
    this.matchedAutomation,
  });

  final String activeUrl;
  final ParsedUrl parsed;
  final UrlDiffResult diff;
  final RiskAssessment risk;
  final bool useCleaned;
  final List<String> unwrappedWrappers;
  final List<String> customRuleMatches;
  final DomainAutomation? matchedAutomation;
}

@lazySingleton
class InspectorRepository {
  InspectorRepository(
    this._platformBridge,
    this._remoteSource,
    this._vaultRepository,
  );

  final IPlatformBridge _platformBridge;
  final RemoteInspectionSource _remoteSource;
  final VaultRepository _vaultRepository;

  UrlCleaner? _cachedCleaner;

  Future<UrlCleaner> _getCleaner() async {
    if (_cachedCleaner != null) return _cachedCleaner!;
    final cachedJson = await _vaultRepository.getCachedClearUrlsJson();
    _cachedCleaner = await UrlCleaner.load(cachedClearUrlsJson: cachedJson);
    return _cachedCleaner!;
  }

  void invalidateCleanerCache() {
    _cachedCleaner = null;
  }

  Future<String?> getInitialUrl() => _platformBridge.getInitialUrl();

  Stream<String> get onNewUrl => _platformBridge.onNewUrl;

  Future<List<HandoffTarget>> getAvailableTargets(String url) =>
      _platformBridge.getAvailableTargets(url);

  Future<bool> openInTarget(String url, HandoffTarget target) =>
      _platformBridge.openInTarget(url, target);

  Future<void> shareUrl(String url) => _platformBridge.shareUrl(url);

  Future<void> dismissSheet() => _platformBridge.dismissSheet();

  Future<LocalInspectionBundle> inspectLocally(
    String rawUrl, {
    required AppPreferencesData prefs,
    required List<CustomRule> customRules,
    required List<DomainAutomation> automations,
  }) async {
    final cleaner = await _getCleaner();
    final unwrapResult = prefs.unwrapWrappers
        ? WrapperUnwrapper.unwrap(rawUrl)
        : WrapperUnwrapResult(originalUrl: rawUrl, unwrappedUrl: rawUrl);
    final urlToInspect = unwrapResult.unwrappedUrl;

    final parsedOriginal = UrlParser.parse(urlToInspect);
    final diff = cleaner.process(
      parsedOriginal,
      applyClearUrls: prefs.applyClearUrls,
    );

    final useCleaned = diff.wasModified;
    final activeUrl = useCleaned ? diff.cleanedUrl : urlToInspect;
    final parsedActive = UrlParser.parse(activeUrl);
    final customMatches = parsedActive.isValid
        ? CustomRulesEngine.evaluate(
            url: activeUrl,
            host: parsedActive.host,
            rules: customRules,
          )
        : const <String>[];
    final automation = parsedActive.isValid
        ? AutomationMatcher.match(parsedActive.host, automations)
        : null;

    final risk = RiskEvaluator.evaluate(
      parsed: parsedActive,
      diff: diff,
      unwrappedWrappers: unwrapResult.wrapperNames,
      customRuleMatches: customMatches,
      blockedByAutomation: automation?.action == AutomationAction.block,
    );

    return LocalInspectionBundle(
      activeUrl: activeUrl,
      parsed: parsedActive,
      diff: diff,
      risk: risk,
      useCleaned: useCleaned,
      unwrappedWrappers: unwrapResult.wrapperNames,
      customRuleMatches: customMatches,
      matchedAutomation: automation,
    );
  }

  Future<UrlDiffResult> cleanParsed(
    ParsedUrl parsed, {
    required bool applyClearUrls,
  }) async {
    final cleaner = await _getCleaner();
    return cleaner.process(parsed, applyClearUrls: applyClearUrls);
  }

  Future<NetworkInspectionResult> inspectDestination(String url) =>
      _remoteSource.inspectDestination(url);

  Future<VirusTotalResult> scanVirusTotal(String url) async {
    final apiKey = await _vaultRepository.getVirusTotalApiKey() ?? '';
    return _remoteSource.scanVirusTotal(url: url, apiKey: apiKey);
  }
}
