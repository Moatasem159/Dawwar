import 'package:dawwar_app/core/api/api_error.dart';
import 'package:dawwar_app/core/l10n/app_localizations.dart';
import 'package:dawwar_app/features/settings/cubits/settings_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class ErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      return _handleDioException(error);
    }
    debugPrint('Unhandled error: $error');
    return ApiErrorModel(message: _l10n.errorUnknown);
  }

  static ApiErrorModel _handleDioException(DioException error) {
    final AppLocalizations l10n = _l10n;
    switch (error.type) {
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        final Object? data = error.response?.data;
        final int? status = error.response?.statusCode;
        if (data is Map<String, dynamic>) {
          return ApiErrorModel.fromJson(data, statusCode: status);
        }
        return ApiErrorModel(message: l10n.errorUnknown, statusCode: status);
      case DioExceptionType.connectionError:
        return ApiErrorModel(message: l10n.errorConnection);
      case DioExceptionType.connectionTimeout:
        return ApiErrorModel(message: l10n.errorConnectionTimeout);
      case DioExceptionType.sendTimeout:
        return ApiErrorModel(message: l10n.errorSendTimeout);
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ApiErrorModel(message: l10n.errorReceiveTimeout);
      case DioExceptionType.badCertificate:
        return ApiErrorModel(message: l10n.errorBadCertificate);
      case DioExceptionType.cancel:
        return ApiErrorModel(message: l10n.errorRequestCancelled);
    }
  }

  static AppLocalizations get _l10n =>
      lookupAppLocalizations(GetIt.I<SettingsCubit>().state.locale);
}