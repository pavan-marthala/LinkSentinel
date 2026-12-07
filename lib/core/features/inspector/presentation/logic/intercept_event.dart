part of 'intercept_bloc.dart';

@freezed
sealed class InterceptEvent with _$InterceptEvent {
  const factory InterceptEvent.initialize({String? initialUrlOverride}) =
      InitializeInterceptEvent;
  const factory InterceptEvent.loadUrl(String rawUrl) = LoadUrlInterceptEvent;
  const factory InterceptEvent.toggleUseCleaned(bool useCleaned) =
      ToggleUseCleanedEvent;
  const factory InterceptEvent.applyEditedUrl(String url) = ApplyEditedUrlEvent;
  const factory InterceptEvent.removeQueryParam(int index) =
      RemoveQueryParamEvent;
  const factory InterceptEvent.inspectDestination() = InspectDestinationEvent;
  const factory InterceptEvent.scanVirusTotal() = ScanVirusTotalEvent;
  const factory InterceptEvent.openTarget(HandoffTarget target) =
      OpenTargetEvent;
  const factory InterceptEvent.shareActiveUrl() = ShareActiveUrlEvent;
  const factory InterceptEvent.dismissSheet() = DismissSheetEvent;
  const factory InterceptEvent.quickBlockDomain() = QuickBlockDomainEvent;
  const factory InterceptEvent.quickAlwaysOpenIn(HandoffTarget target) =
      QuickAlwaysOpenInEvent;
}
