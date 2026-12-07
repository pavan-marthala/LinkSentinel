part of 'home_bloc.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  const factory HomeEvent.load() = LoadHomeEvent;
  const factory HomeEvent.refreshDefaultBrowser() = RefreshDefaultBrowserEvent;
  const factory HomeEvent.requestDefaultBrowser() = RequestDefaultBrowserEvent;
  const factory HomeEvent.toggleClearUrls(bool enabled) = ToggleClearUrlsEvent;
  const factory HomeEvent.toggleUnwrapWrappers(bool enabled) =
      ToggleUnwrapWrappersEvent;
  const factory HomeEvent.toggleAutoUnshorten(bool enabled) =
      ToggleAutoUnshortenEvent;
  const factory HomeEvent.changeThemeMode(AppThemeMode mode) =
      ChangeThemeModeEvent;
  const factory HomeEvent.saveVirusTotalKey(String? apiKey) =
      SaveVirusTotalKeyEvent;
  const factory HomeEvent.openExternalUrl(String url) = OpenExternalUrlEvent;
}
