import 'package:get_it/get_it.dart';

import '../network/network_inspector.dart';
import '../platform/android_bridge.dart';
import '../settings/app_preferences.dart';
import '../features/home/presentation/logic/home_bloc.dart';
import '../features/interceptor/presentation/logic/intercept_bloc.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  if (!getIt.isRegistered<AndroidBridge>()) {
    getIt.registerLazySingleton<AndroidBridge>(MethodChannelAndroidBridge.new);
  }
  if (!getIt.isRegistered<AppPreferencesStore>()) {
    getIt.registerLazySingleton<AppPreferencesStore>(AppPreferencesStore.new);
  }
  if (!getIt.isRegistered<NetworkInspector>()) {
    getIt.registerLazySingleton<NetworkInspector>(NetworkInspector.new);
  }
  if (!getIt.isRegistered<HomeBloc>()) {
    getIt.registerFactory<HomeBloc>(
      () => HomeBloc(
        bridge: getIt<AndroidBridge>(),
        preferencesStore: getIt<AppPreferencesStore>(),
      ),
    );
  }
  if (!getIt.isRegistered<InterceptBloc>()) {
    getIt.registerFactory<InterceptBloc>(
      () => InterceptBloc(
        bridge: getIt<AndroidBridge>(),
        preferencesStore: getIt<AppPreferencesStore>(),
        networkInspector: getIt<NetworkInspector>(),
      ),
    );
  }
}
