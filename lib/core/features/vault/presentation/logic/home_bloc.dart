import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../utils/state_status.dart';
import '../../data/model/vault_models.dart';
import '../../data/repository/vault_repository.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._vaultRepository) : super(const HomeState()) {
    on<LoadHomeEvent>(_onLoad);
    on<RefreshDefaultBrowserEvent>(_onRefreshDefault);
    on<RequestDefaultBrowserEvent>(_onRequestDefault);
    on<ToggleClearUrlsEvent>(_onToggleClearUrls);
    on<ToggleUnwrapWrappersEvent>(_onToggleUnwrapWrappers);
    on<ToggleAutoUnshortenEvent>(_onToggleAutoUnshorten);
    on<ChangeThemeModeEvent>(_onChangeThemeMode);
    on<SaveVirusTotalKeyEvent>(_onSaveVirusTotalKey);
    on<OpenExternalUrlEvent>(_onOpenExternalUrl);
  }

  final VaultRepository _vaultRepository;

  Future<void> _onLoad(LoadHomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: StateStatus.loading));
    final prefs = await _vaultRepository.getPreferences();
    final isDefault = await _vaultRepository.isDefaultBrowser();
    emit(
      state.copyWith(
        status: StateStatus.loaded,
        isDefaultBrowser: isDefault,
        preferences: prefs,
      ),
    );
  }

  Future<void> _onRefreshDefault(
    RefreshDefaultBrowserEvent event,
    Emitter<HomeState> emit,
  ) async {
    final isDefault = await _vaultRepository.isDefaultBrowser();
    emit(state.copyWith(isDefaultBrowser: isDefault));
  }

  Future<void> _onRequestDefault(
    RequestDefaultBrowserEvent event,
    Emitter<HomeState> emit,
  ) async {
    final granted = await _vaultRepository.requestDefaultBrowserRole();
    emit(state.copyWith(isDefaultBrowser: granted));
  }

  Future<void> _onToggleClearUrls(
    ToggleClearUrlsEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(applyClearUrls: event.enabled);
    emit(state.copyWith(preferences: updated));
    await _vaultRepository.savePreferences(updated);
  }

  Future<void> _onToggleUnwrapWrappers(
    ToggleUnwrapWrappersEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(unwrapWrappers: event.enabled);
    emit(state.copyWith(preferences: updated));
    await _vaultRepository.savePreferences(updated);
  }

  Future<void> _onToggleAutoUnshorten(
    ToggleAutoUnshortenEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(
      autoUnshortenShorteners: event.enabled,
    );
    emit(state.copyWith(preferences: updated));
    await _vaultRepository.savePreferences(updated);
  }

  Future<void> _onChangeThemeMode(
    ChangeThemeModeEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(themeMode: event.mode);
    emit(state.copyWith(preferences: updated));
    await _vaultRepository.savePreferences(updated);
  }

  Future<void> _onSaveVirusTotalKey(
    SaveVirusTotalKeyEvent event,
    Emitter<HomeState> emit,
  ) async {
    await _vaultRepository.saveVirusTotalApiKey(event.apiKey);
    final prefs = await _vaultRepository.getPreferences();
    emit(state.copyWith(preferences: prefs));
  }

  Future<void> _onOpenExternalUrl(
    OpenExternalUrlEvent event,
    Emitter<HomeState> emit,
  ) async {
    await _vaultRepository.openExternalUrl(event.url);
  }
}
