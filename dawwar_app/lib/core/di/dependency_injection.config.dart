// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/sources/local/auth_local_data_source.dart'
    as _i625;
import '../../features/auth/data/sources/remote/auth_remote_data_source.dart'
    as _i865;
import '../../features/auth/domain/repository/auth_repository.dart' as _i961;
import '../../features/auth/domain/usecases/create_user_usecase.dart' as _i266;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/logout_usecase.dart' as _i48;
import '../../features/auth/domain/usecases/verify_otp_usecase.dart' as _i503;
import '../../features/settings/cubits/settings_cubit.dart' as _i993;
import '../api/dio_factory.dart' as _i1008;
import '../api/interceptors/accept_language_interceptor.dart' as _i41;
import '../api/interceptors/auth_interceptor.dart' as _i861;
import '../auth/auth_session.dart' as _i286;
import '../storage/shared_preferences_factory.dart' as _i320;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final sharedPreferencesFactory = _$SharedPreferencesFactory();
    final dioFactory = _$DioFactory();
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => sharedPreferencesFactory.instance,
      preResolve: true,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => sharedPreferencesFactory.secureStorageInstance,
    );
    gh.lazySingleton<_i993.SettingsCubit>(() => _i993.SettingsCubit());
    gh.factory<_i320.SharedPreferencesService>(
      () => _i320.SharedPreferencesService(
        gh<_i460.SharedPreferences>(),
        gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i41.AcceptLanguageInterceptor>(
      () => _i41.AcceptLanguageInterceptor(gh<_i993.SettingsCubit>()),
    );
    gh.lazySingleton<_i625.AuthLocalDataSource>(
      () => _i625.AuthLocalDataSource(gh<_i320.SharedPreferencesService>()),
    );
    gh.lazySingleton<_i286.AuthSession>(
      () => _i286.AuthSession(gh<_i625.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i861.AuthInterceptor>(
      () => _i861.AuthInterceptor(
        gh<_i286.AuthSession>(),
        gh<_i41.AcceptLanguageInterceptor>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => dioFactory.createInstance(
        gh<_i41.AcceptLanguageInterceptor>(),
        gh<_i861.AuthInterceptor>(),
      ),
    );
    gh.lazySingleton<_i865.AuthRemoteDataSource>(
      () => _i865.AuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i961.AuthRepository>(
      () => _i961.AuthRepository(
        gh<_i865.AuthRemoteDataSource>(),
        gh<_i286.AuthSession>(),
        gh<_i625.AuthLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i266.CreateUserUsecase>(
      () => _i266.CreateUserUsecase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i188.LoginUsecase>(
      () => _i188.LoginUsecase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i48.LogoutUsecase>(
      () => _i48.LogoutUsecase(gh<_i961.AuthRepository>()),
    );
    gh.lazySingleton<_i503.VerifyOtpUsecase>(
      () => _i503.VerifyOtpUsecase(gh<_i961.AuthRepository>()),
    );
    return this;
  }
}

class _$SharedPreferencesFactory extends _i320.SharedPreferencesFactory {}

class _$DioFactory extends _i1008.DioFactory {}
