import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../utils/state_status.dart';
import '../../../vault/data/model/vault_models.dart';
import '../../../vault/data/repository/vault_repository.dart';
import '../../data/data_source/local_inspection_engine.dart';
import '../../data/model/inspection_models.dart';
import '../../data/repository/inspector_repository.dart';

part 'intercept_event.dart';
part 'intercept_state.dart';
part 'intercept_bloc.freezed.dart';

@injectable
class InterceptBloc extends Bloc<InterceptEvent, InterceptState> {
  InterceptBloc(this._inspectorRepository, this._vaultRepository)
    : super(InterceptState.initial()) {
    on<InitializeInterceptEvent>(_onInitialize);
    on<LoadUrlInterceptEvent>(_onLoadUrl);
    on<ToggleUseCleanedEvent>(_onToggleUseCleaned);
    on<ApplyEditedUrlEvent>(_onApplyEditedUrl);
    on<RemoveQueryParamEvent>(_onRemoveQueryParam);
    on<InspectDestinationEvent>(_onInspectDestination);
    on<ScanVirusTotalEvent>(_onScanVirusTotal);
    on<OpenTargetEvent>(_onOpenTarget);
    on<ShareActiveUrlEvent>(_onShareActiveUrl);
    on<DismissSheetEvent>(_onDismissSheet);
    on<QuickBlockDomainEvent>(_onQuickBlockDomain);
    on<QuickAlwaysOpenInEvent>(_onQuickAlwaysOpenIn);
  }

  final InspectorRepository _inspectorRepository;
  final VaultRepository _vaultRepository;

  AppPreferencesData _prefs = const AppPreferencesData();
  List<CustomRule> _customRules = const [];
  List<DomainAutomation> _automations = const [];
  StreamSubscription<String>? _urlSub;

  Future<void> _onInitialize(
    InitializeInterceptEvent event,
    Emitter<InterceptState> emit,
  ) async {
    emit(InterceptState.initial().copyWith(status: StateStatus.loading));
    _prefs = await _vaultRepository.getPreferences();
    _customRules = await _vaultRepository.getCustomRules();
    _automations = await _vaultRepository.getAutomations();

    _urlSub?.cancel();
    _urlSub = _inspectorRepository.onNewUrl.listen((url) {
      if (!isClosed) {
        add(LoadUrlInterceptEvent(url));
      }
    });

    final initialUrl =
        event.initialUrlOverride ??
        await _inspectorRepository.getInitialUrl() ??
        '';
    await _loadUrlIntoState(initialUrl, emit, allowAutoOpen: true);
  }

  Future<void> _onLoadUrl(
    LoadUrlInterceptEvent event,
    Emitter<InterceptState> emit,
  ) async {
    _prefs = await _vaultRepository.getPreferences();
    _customRules = await _vaultRepository.getCustomRules();
    _automations = await _vaultRepository.getAutomations();
    await _loadUrlIntoState(event.rawUrl, emit, allowAutoOpen: true);
  }

  Future<void> _loadUrlIntoState(
    String rawUrl,
    Emitter<InterceptState> emit, {
    bool allowAutoOpen = false,
  }) async {
    final bundle = await _inspectorRepository.inspectLocally(
      rawUrl,
      prefs: _prefs,
      customRules: _customRules,
      automations: _automations,
    );

    final targets = bundle.parsed.isValid
        ? await _inspectorRepository.getAvailableTargets(bundle.activeUrl)
        : const <HandoffTarget>[];

    emit(
      state.copyWith(
        status: StateStatus.loaded,
        originalUrl: rawUrl,
        activeUrl: bundle.activeUrl,
        parsed: bundle.parsed,
        diff: bundle.diff,
        risk: bundle.risk,
        useCleaned: bundle.useCleaned,
        hasVirusTotalKey: _prefs.hasVirusTotalKey,
        matchedAutomation: bundle.matchedAutomation,
        networkResult: null,
        virusTotalResult: null,
        targets: targets,
      ),
    );

    if (bundle.parsed.isValid) {
      unawaited(
        _vaultRepository.recordHistory(
          InspectionHistoryEntry(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            originalUrl: rawUrl,
            activeUrl: bundle.activeUrl,
            riskLevel: bundle.risk.level,
            timestamp: DateTime.now(),
          ),
        ),
      );

      // Auto-open safety guardrail: never auto-open on High/Critical risk.
      final auto = bundle.matchedAutomation;
      if (allowAutoOpen &&
          auto != null &&
          auto.action == AutomationAction.openTarget &&
          auto.autoOpen &&
          bundle.risk.level != RiskLevel.high &&
          bundle.risk.level != RiskLevel.critical &&
          auto.targetPackage != null) {
        final matchTarget = targets.where(
          (t) => t.packageName == auto.targetPackage,
        );
        if (matchTarget.isNotEmpty) {
          await _inspectorRepository.openInTarget(
            bundle.activeUrl,
            matchTarget.first,
          );
          return;
        }
      }

      if (_prefs.autoUnshortenShorteners && bundle.diff.isShortener) {
        add(const InspectDestinationEvent());
      }
    }
  }

  void _onToggleUseCleaned(
    ToggleUseCleanedEvent event,
    Emitter<InterceptState> emit,
  ) {
    final activeUrl = event.useCleaned
        ? state.diff.cleanedUrl
        : state.diff.originalUrl;
    final parsed = UrlParser.parse(activeUrl);
    final risk = RiskEvaluator.evaluate(
      parsed: parsed,
      diff: state.diff,
      networkSignals: state.networkResult?.toRiskSignals(),
      virusTotalDetections: state.virusTotalResult?.totalDetections ?? 0,
      blockedByAutomation:
          state.matchedAutomation?.action == AutomationAction.block,
    );
    emit(
      state.copyWith(
        useCleaned: event.useCleaned,
        activeUrl: activeUrl,
        parsed: parsed,
        risk: risk,
      ),
    );
  }

  Future<void> _onApplyEditedUrl(
    ApplyEditedUrlEvent event,
    Emitter<InterceptState> emit,
  ) async {
    final parsed = UrlParser.parse(event.url);
    final diff = await _inspectorRepository.cleanParsed(
      parsed,
      applyClearUrls: _prefs.applyClearUrls,
    );
    final risk = RiskEvaluator.evaluate(
      parsed: parsed,
      diff: diff,
      networkSignals: state.networkResult?.toRiskSignals(),
      virusTotalDetections: state.virusTotalResult?.totalDetections ?? 0,
      blockedByAutomation:
          state.matchedAutomation?.action == AutomationAction.block,
    );
    emit(
      state.copyWith(
        activeUrl: event.url,
        parsed: parsed,
        diff: diff,
        risk: risk,
      ),
    );
  }

  void _onRemoveQueryParam(
    RemoveQueryParamEvent event,
    Emitter<InterceptState> emit,
  ) {
    final params = state.parsed.queryParams;
    if (event.index < 0 || event.index >= params.length) return;
    final remaining = List<QueryParam>.from(params)..removeAt(event.index);
    final active = state.activeUrl;
    final qIdx = active.indexOf('?');
    final hashIdx = active.indexOf('#');
    final base = qIdx != -1
        ? active.substring(0, qIdx)
        : (hashIdx != -1 ? active.substring(0, hashIdx) : active);
    final fragment = hashIdx != -1 ? active.substring(hashIdx) : '';
    final rebuilt = remaining.isEmpty
        ? '$base$fragment'
        : '$base?${remaining.map((p) => p.value.isEmpty ? Uri.encodeQueryComponent(p.key) : '${Uri.encodeQueryComponent(p.key)}=${Uri.encodeQueryComponent(p.value)}').join('&')}$fragment';
    add(ApplyEditedUrlEvent(rebuilt));
  }

  Future<void> _onInspectDestination(
    InspectDestinationEvent event,
    Emitter<InterceptState> emit,
  ) async {
    if (!state.parsed.isValid || state.isInspectingNetwork) return;
    emit(state.copyWith(isInspectingNetwork: true));

    final result = await _inspectorRepository.inspectDestination(
      state.activeUrl,
    );

    var updatedUrl = state.activeUrl;
    var updatedDiff = state.diff;
    var updatedUseCleaned = state.useCleaned;

    if (result.finalUrl.isNotEmpty && result.finalUrl != state.activeUrl) {
      final finalParsed = UrlParser.parse(result.finalUrl);
      if (finalParsed.isValid) {
        updatedDiff = await _inspectorRepository.cleanParsed(
          finalParsed,
          applyClearUrls: _prefs.applyClearUrls,
        );
        updatedUseCleaned = updatedDiff.wasModified;
        updatedUrl = updatedUseCleaned
            ? updatedDiff.cleanedUrl
            : result.finalUrl;
      } else {
        updatedUrl = result.finalUrl;
      }
    }

    final parsedUpdated = UrlParser.parse(updatedUrl);
    final risk = RiskEvaluator.evaluate(
      parsed: parsedUpdated,
      diff: updatedDiff,
      networkSignals: result.toRiskSignals(),
      virusTotalDetections: state.virusTotalResult?.totalDetections ?? 0,
      blockedByAutomation:
          state.matchedAutomation?.action == AutomationAction.block,
    );
    final targets = parsedUpdated.isValid
        ? await _inspectorRepository.getAvailableTargets(updatedUrl)
        : state.targets;

    emit(
      state.copyWith(
        isInspectingNetwork: false,
        networkResult: result,
        activeUrl: updatedUrl,
        parsed: parsedUpdated,
        diff: updatedDiff,
        useCleaned: updatedUseCleaned,
        risk: risk,
        targets: targets,
      ),
    );
  }

  Future<void> _onScanVirusTotal(
    ScanVirusTotalEvent event,
    Emitter<InterceptState> emit,
  ) async {
    if (!state.parsed.isValid || state.isScanningVirusTotal) return;
    emit(state.copyWith(isScanningVirusTotal: true));

    final vtResult = await _inspectorRepository.scanVirusTotal(state.activeUrl);

    final risk = RiskEvaluator.evaluate(
      parsed: state.parsed,
      diff: state.diff,
      networkSignals: state.networkResult?.toRiskSignals(),
      virusTotalDetections: vtResult.totalDetections,
      blockedByAutomation:
          state.matchedAutomation?.action == AutomationAction.block,
    );

    emit(
      state.copyWith(
        isScanningVirusTotal: false,
        virusTotalResult: vtResult,
        risk: risk,
      ),
    );
  }

  Future<void> _onOpenTarget(
    OpenTargetEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await _inspectorRepository.openInTarget(state.activeUrl, event.target);
  }

  Future<void> _onShareActiveUrl(
    ShareActiveUrlEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await _inspectorRepository.shareUrl(state.activeUrl);
  }

  Future<void> _onDismissSheet(
    DismissSheetEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await _inspectorRepository.dismissSheet();
  }

  Future<void> _onQuickBlockDomain(
    QuickBlockDomainEvent event,
    Emitter<InterceptState> emit,
  ) async {
    if (!state.parsed.isValid) return;
    final host = state.parsed.host.toLowerCase();
    final alreadyBlocked = _customRules.any(
      (r) => !r.isRegex && r.pattern.trim().toLowerCase() == host,
    );
    if (!alreadyBlocked) {
      await _vaultRepository.saveCustomRule(
        CustomRule(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: 'Blocked: $host',
          pattern: host,
          isRegex: false,
          createdAt: DateTime.now(),
        ),
      );
      _customRules = await _vaultRepository.getCustomRules();
    }
    await _loadUrlIntoState(state.originalUrl, emit);
  }

  Future<void> _onQuickAlwaysOpenIn(
    QuickAlwaysOpenInEvent event,
    Emitter<InterceptState> emit,
  ) async {
    if (!state.parsed.isValid) return;
    final host = state.parsed.host.toLowerCase();
    final existing = _automations.where(
      (a) => a.domain.trim().toLowerCase() == host,
    );
    final automation = DomainAutomation(
      id: existing.isNotEmpty
          ? existing.first.id
          : DateTime.now().microsecondsSinceEpoch.toString(),
      domain: host,
      action: AutomationAction.openTarget,
      targetPackage: event.target.packageName,
      targetLabel: event.target.label,
      autoOpen: true,
      createdAt: DateTime.now(),
    );
    await _vaultRepository.saveAutomation(automation);
    _automations = await _vaultRepository.getAutomations();
    await _loadUrlIntoState(state.originalUrl, emit);
  }

  @override
  Future<void> close() {
    _urlSub?.cancel();
    return super.close();
  }
}
