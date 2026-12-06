import 'package:bloc/bloc.dart';

import '../../../../platform/android_bridge.dart';
import '../../../../settings/app_preferences.dart';
import '../../../../utils/state_status.dart';

sealed class HomeEvent {
  const HomeEvent();
}

class LoadHomeEvent extends HomeEvent {
  const LoadHomeEvent();
}

class RefreshDefaultBrowserEvent extends HomeEvent {
  const RefreshDefaultBrowserEvent();
}

class RequestDefaultBrowserEvent extends HomeEvent {
  const RequestDefaultBrowserEvent();
}

class ToggleClearUrlsEvent extends HomeEvent {
  const ToggleClearUrlsEvent(this.enabled);
  final bool enabled;
}

class ToggleAutoUnshortenEvent extends HomeEvent {
  const ToggleAutoUnshortenEvent(this.enabled);
  final bool enabled;
}

class HomeState {
  const HomeState({
    this.status = StateStatus.initial,
    this.isDefaultBrowser = false,
    this.preferences = const AppPreferencesData(),
  });

  final StateStatus status;
  final bool isDefaultBrowser;
  final AppPreferencesData preferences;

  HomeState copyWith({
    StateStatus? status,
    bool? isDefaultBrowser,
    AppPreferencesData? preferences,
  }) {
    return HomeState(
      status: status ?? this.status,
      isDefaultBrowser: isDefaultBrowser ?? this.isDefaultBrowser,
      preferences: preferences ?? this.preferences,
    );
  }
}

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required this.bridge,
    required this.preferencesStore,
  }) : super(const HomeState()) {
    on<LoadHomeEvent>(_onLoad);
    on<RefreshDefaultBrowserEvent>(_onRefreshDefault);
    on<RequestDefaultBrowserEvent>(_onRequestDefault);
    on<ToggleClearUrlsEvent>(_onToggleClearUrls);
    on<ToggleAutoUnshortenEvent>(_onToggleAutoUnshorten);
  }

  final AndroidBridge bridge;
  final AppPreferencesStore preferencesStore;

  Future<void> _onLoad(LoadHomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: StateStatus.loading));
    final prefs = await preferencesStore.load();
    final isDefault = await bridge.isDefaultBrowser();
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
    final isDefault = await bridge.isDefaultBrowser();
    emit(state.copyWith(isDefaultBrowser: isDefault));
  }

  Future<void> _onRequestDefault(
    RequestDefaultBrowserEvent event,
    Emitter<HomeState> emit,
  ) async {
    final granted = await bridge.requestDefaultBrowserRole();
    emit(state.copyWith(isDefaultBrowser: granted));
  }

  Future<void> _onToggleClearUrls(
    ToggleClearUrlsEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(applyClearUrls: event.enabled);
    emit(state.copyWith(preferences: updated));
    await preferencesStore.save(updated);
  }

  Future<void> _onToggleAutoUnshorten(
    ToggleAutoUnshortenEvent event,
    Emitter<HomeState> emit,
  ) async {
    final updated = state.preferences.copyWith(
      autoUnshortenShorteners: event.enabled,
    );
    emit(state.copyWith(preferences: updated));
    await preferencesStore.save(updated);
  }
}
