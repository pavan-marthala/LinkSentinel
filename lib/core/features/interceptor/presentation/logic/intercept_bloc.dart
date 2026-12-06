import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../../inspection/risk_evaluator.dart';
import '../../../../inspection/url_cleaner.dart';
import '../../../../inspection/url_parser.dart';
import '../../../../network/network_inspector.dart';
import '../../../../platform/android_bridge.dart';
import '../../../../settings/app_preferences.dart';
import '../../../../utils/state_status.dart';

sealed class InterceptEvent {
  const InterceptEvent();
}

class InitializeInterceptEvent extends InterceptEvent {
  const InitializeInterceptEvent({this.initialUrlOverride});
  final String? initialUrlOverride;
}

class LoadUrlInterceptEvent extends InterceptEvent {
  const LoadUrlInterceptEvent(this.rawUrl);
  final String rawUrl;
}

class ToggleUseCleanedEvent extends InterceptEvent {
  const ToggleUseCleanedEvent(this.useCleaned);
  final bool useCleaned;
}

class ApplyEditedUrlEvent extends InterceptEvent {
  const ApplyEditedUrlEvent(this.url);
  final String url;
}

class RemoveQueryParamEvent extends InterceptEvent {
  const RemoveQueryParamEvent(this.index);
  final int index;
}

class InspectDestinationEvent extends InterceptEvent {
  const InspectDestinationEvent();
}

class OpenTargetEvent extends InterceptEvent {
  const OpenTargetEvent(this.target);
  final HandoffTarget target;
}

class ShareActiveUrlEvent extends InterceptEvent {
  const ShareActiveUrlEvent();
}

class DismissSheetEvent extends InterceptEvent {
  const DismissSheetEvent();
}

class InterceptState {
  const InterceptState({
    this.status = StateStatus.initial,
    this.originalUrl = '',
    this.activeUrl = '',
    required this.parsed,
    this.diff = const UrlDiffResult(originalUrl: '', cleanedUrl: ''),
    required this.risk,
    this.useCleaned = true,
    this.isInspectingNetwork = false,
    this.networkResult,
    this.targets = const [],
  });

  factory InterceptState.initial() {
    final emptyParsed = UrlParser.parse('');
    const emptyDiff = UrlDiffResult(originalUrl: '', cleanedUrl: '');
    return InterceptState(
      parsed: emptyParsed,
      diff: emptyDiff,
      risk: RiskEvaluator.evaluate(parsed: emptyParsed, diff: emptyDiff),
    );
  }

  final StateStatus status;
  final String originalUrl;
  final String activeUrl;
  final ParsedUrl parsed;
  final UrlDiffResult diff;
  final RiskAssessment risk;
  final bool useCleaned;
  final bool isInspectingNetwork;
  final NetworkInspectionResult? networkResult;
  final List<HandoffTarget> targets;

  InterceptState copyWith({
    StateStatus? status,
    String? originalUrl,
    String? activeUrl,
    ParsedUrl? parsed,
    UrlDiffResult? diff,
    RiskAssessment? risk,
    bool? useCleaned,
    bool? isInspectingNetwork,
    NetworkInspectionResult? networkResult,
    bool clearNetworkResult = false,
    List<HandoffTarget>? targets,
  }) {
    return InterceptState(
      status: status ?? this.status,
      originalUrl: originalUrl ?? this.originalUrl,
      activeUrl: activeUrl ?? this.activeUrl,
      parsed: parsed ?? this.parsed,
      diff: diff ?? this.diff,
      risk: risk ?? this.risk,
      useCleaned: useCleaned ?? this.useCleaned,
      isInspectingNetwork: isInspectingNetwork ?? this.isInspectingNetwork,
      networkResult: clearNetworkResult
          ? null
          : (networkResult ?? this.networkResult),
      targets: targets ?? this.targets,
    );
  }
}

class InterceptBloc extends Bloc<InterceptEvent, InterceptState> {
  InterceptBloc({
    required this.bridge,
    required this.preferencesStore,
    required this.networkInspector,
    UrlCleaner? cleanerOverride,
  }) : _cleaner = cleanerOverride,
       super(InterceptState.initial()) {
    on<InitializeInterceptEvent>(_onInitialize);
    on<LoadUrlInterceptEvent>(_onLoadUrl);
    on<ToggleUseCleanedEvent>(_onToggleUseCleaned);
    on<ApplyEditedUrlEvent>(_onApplyEditedUrl);
    on<RemoveQueryParamEvent>(_onRemoveQueryParam);
    on<InspectDestinationEvent>(_onInspectDestination);
    on<OpenTargetEvent>(_onOpenTarget);
    on<ShareActiveUrlEvent>(_onShareActiveUrl);
    on<DismissSheetEvent>(_onDismissSheet);
  }

  final AndroidBridge bridge;
  final AppPreferencesStore preferencesStore;
  final NetworkInspector networkInspector;
  UrlCleaner? _cleaner;
  AppPreferencesData _prefs = const AppPreferencesData();
  StreamSubscription<String>? _urlSub;

  Future<void> _onInitialize(
    InitializeInterceptEvent event,
    Emitter<InterceptState> emit,
  ) async {
    emit(state.copyWith(status: StateStatus.loading));
    _prefs = await preferencesStore.load();
    _cleaner ??= await UrlCleaner.loadFromAssets();

    _urlSub?.cancel();
    _urlSub = bridge.onNewUrl.listen((url) {
      if (!isClosed) {
        add(LoadUrlInterceptEvent(url));
      }
    });

    final initialUrl =
        event.initialUrlOverride ?? await bridge.getInitialUrl() ?? '';
    await _loadUrlIntoState(initialUrl, emit);
  }

  Future<void> _onLoadUrl(
    LoadUrlInterceptEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await _loadUrlIntoState(event.rawUrl, emit);
  }

  Future<void> _loadUrlIntoState(
    String rawUrl,
    Emitter<InterceptState> emit,
  ) async {
    final parsedOriginal = UrlParser.parse(rawUrl);
    final diff = (_cleaner != null)
        ? _cleaner!.process(parsedOriginal, applyClearUrls: _prefs.applyClearUrls)
        : UrlDiffResult(originalUrl: rawUrl, cleanedUrl: rawUrl);

    final useCleaned = diff.wasModified;
    final activeUrl = useCleaned ? diff.cleanedUrl : rawUrl;
    final parsedActive = UrlParser.parse(activeUrl);
    final risk = RiskEvaluator.evaluate(parsed: parsedActive, diff: diff);

    final targets = parsedOriginal.isValid
        ? await bridge.getAvailableTargets(activeUrl)
        : const <HandoffTarget>[];

    emit(
      state.copyWith(
        status: StateStatus.loaded,
        originalUrl: rawUrl,
        activeUrl: activeUrl,
        parsed: parsedActive,
        diff: diff,
        risk: risk,
        useCleaned: useCleaned,
        clearNetworkResult: true,
        targets: targets,
      ),
    );

    if (parsedOriginal.isValid &&
        _prefs.autoUnshortenShorteners &&
        diff.isShortener) {
      add(const InspectDestinationEvent());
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

  void _onApplyEditedUrl(
    ApplyEditedUrlEvent event,
    Emitter<InterceptState> emit,
  ) {
    final parsed = UrlParser.parse(event.url);
    final diff = (_cleaner != null)
        ? _cleaner!.process(parsed, applyClearUrls: _prefs.applyClearUrls)
        : UrlDiffResult(originalUrl: event.url, cleanedUrl: event.url);
    final risk = RiskEvaluator.evaluate(
      parsed: parsed,
      diff: diff,
      networkSignals: state.networkResult?.toRiskSignals(),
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

    final result = await networkInspector.inspect(state.activeUrl);

    var updatedUrl = state.activeUrl;
    var updatedDiff = state.diff;
    var updatedUseCleaned = state.useCleaned;

    if (result.finalUrl.isNotEmpty && result.finalUrl != state.activeUrl) {
      final finalParsed = UrlParser.parse(result.finalUrl);
      if (finalParsed.isValid && _cleaner != null) {
        updatedDiff = _cleaner!.process(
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
    );
    final targets = parsedUpdated.isValid
        ? await bridge.getAvailableTargets(updatedUrl)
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

  Future<void> _onOpenTarget(
    OpenTargetEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await bridge.openInTarget(state.activeUrl, event.target);
  }

  Future<void> _onShareActiveUrl(
    ShareActiveUrlEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await bridge.shareUrl(state.activeUrl);
  }

  Future<void> _onDismissSheet(
    DismissSheetEvent event,
    Emitter<InterceptState> emit,
  ) async {
    await bridge.dismissSheet();
  }

  @override
  Future<void> close() {
    _urlSub?.cancel();
    return super.close();
  }
}
