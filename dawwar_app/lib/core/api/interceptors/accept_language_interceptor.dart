import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AcceptLanguageInterceptor extends Interceptor {
  final SettingsCubit _settingsCubit;

  AcceptLanguageInterceptor(this._settingsCubit);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Accept-Language'] =
        _settingsCubit.state.locale.languageCode;
    handler.next(options);
  }
}