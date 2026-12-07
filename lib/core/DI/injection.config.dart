// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:link_sentinel/core/database/app_database.dart' as _i329;
import 'package:link_sentinel/core/features/inspector/data/data_source/platform_bridge.dart'
    as _i313;
import 'package:link_sentinel/core/features/inspector/data/data_source/remote_inspection_source.dart'
    as _i1059;
import 'package:link_sentinel/core/features/inspector/data/repository/inspector_repository.dart'
    as _i629;
import 'package:link_sentinel/core/features/inspector/presentation/logic/intercept_bloc.dart'
    as _i33;
import 'package:link_sentinel/core/features/vault/data/data_source/vault_local_data_source.dart'
    as _i689;
import 'package:link_sentinel/core/features/vault/data/repository/vault_repository.dart'
    as _i614;
import 'package:link_sentinel/core/features/vault/presentation/logic/home_bloc.dart'
    as _i106;
import 'package:link_sentinel/core/features/vault/presentation/logic/vault_bloc.dart'
    as _i585;
import 'package:link_sentinel/core/security/secure_key_store.dart' as _i816;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i329.AppDatabase>(() => _i329.AppDatabase());
    gh.lazySingleton<_i1059.RemoteInspectionSource>(
      () => _i1059.RemoteInspectionSource.create(),
    );
    gh.lazySingleton<_i816.SecureKeyStore>(() => _i816.SecureKeyStore());
    gh.lazySingleton<_i313.IPlatformBridge>(
      () => _i313.MethodChannelPlatformBridge(),
    );
    gh.lazySingleton<_i689.VaultLocalDataSource>(
      () => _i689.VaultLocalDataSource(
        gh<_i329.AppDatabase>(),
        gh<_i816.SecureKeyStore>(),
      ),
    );
    gh.lazySingleton<_i614.VaultRepository>(
      () => _i614.VaultRepository(
        gh<_i689.VaultLocalDataSource>(),
        gh<_i313.IPlatformBridge>(),
      ),
    );
    gh.lazySingleton<_i629.InspectorRepository>(
      () => _i629.InspectorRepository(
        gh<_i313.IPlatformBridge>(),
        gh<_i1059.RemoteInspectionSource>(),
        gh<_i614.VaultRepository>(),
      ),
    );
    gh.factory<_i106.HomeBloc>(
      () => _i106.HomeBloc(gh<_i614.VaultRepository>()),
    );
    gh.factory<_i585.VaultBloc>(
      () => _i585.VaultBloc(
        gh<_i614.VaultRepository>(),
        gh<_i629.InspectorRepository>(),
      ),
    );
    gh.factory<_i33.InterceptBloc>(
      () => _i33.InterceptBloc(
        gh<_i629.InspectorRepository>(),
        gh<_i614.VaultRepository>(),
      ),
    );
    return this;
  }
}
