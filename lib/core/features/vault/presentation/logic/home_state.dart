part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(StateStatus.initial) StateStatus status,
    @Default(false) bool isDefaultBrowser,
    @Default(AppPreferencesData()) AppPreferencesData preferences,
  }) = _HomeState;
}
