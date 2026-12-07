part of 'intercept_bloc.dart';

@freezed
abstract class InterceptState with _$InterceptState {
  const factory InterceptState({
    @Default(StateStatus.initial) StateStatus status,
    @Default('') String originalUrl,
    @Default('') String activeUrl,
    required ParsedUrl parsed,
    @Default(UrlDiffResult(originalUrl: '', cleanedUrl: '')) UrlDiffResult diff,
    required RiskAssessment risk,
    @Default(true) bool useCleaned,
    @Default(false) bool isInspectingNetwork,
    NetworkInspectionResult? networkResult,
    @Default(false) bool isScanningVirusTotal,
    VirusTotalResult? virusTotalResult,
    @Default(false) bool hasVirusTotalKey,
    DomainAutomation? matchedAutomation,
    @Default([]) List<HandoffTarget> targets,
  }) = _InterceptState;

  factory InterceptState.initial() {
    final emptyParsed = UrlParser.parse('');
    const emptyDiff = UrlDiffResult(originalUrl: '', cleanedUrl: '');
    return InterceptState(
      parsed: emptyParsed,
      diff: emptyDiff,
      risk: RiskEvaluator.evaluate(parsed: emptyParsed, diff: emptyDiff),
    );
  }
}
