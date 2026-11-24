import 'package:dawwar_app/core/api/dio_factory.dart';
import 'package:dawwar_app/core/api/interceptors/accept_language_interceptor.dart';
import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/features/auth/data/model/auth_tokens_model.dart';
import 'package:dawwar_app/features/auth/data/model/refresh_token_request_model.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Only one refresh runs at a time: each refresh rotates the refresh token,
/// and the backend revokes the whole session if an old one is reused.
@lazySingleton
class AuthInterceptor extends Interceptor {
  static const Duration _refreshMargin = Duration(seconds: 30);
  static const String _retriedKey = 'auth_retried';
  static const List<String> _publicPathPrefixes = ['/auth/'];
  final AuthSession _session;

  /// Has no [AuthInterceptor], so refreshes and retries can't loop.
  final Dio _plainDio;
  Future<AuthTokens?>? _refreshing;

  AuthInterceptor(this._session, AcceptLanguageInterceptor acceptLanguage)
    : _plainDio = buildDio(interceptors: [acceptLanguage]);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_isPublic(options)) return handler.next(options);

    AuthTokens? tokens = _session.tokens;
    if (tokens != null && tokens.accessTokenExpiresWithin(_refreshMargin)) {
      tokens = await _refresh() ?? _session.tokens;
    }
    if (tokens != null) _setBearer(options, tokens.accessToken);
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final RequestOptions options = err.requestOptions;
    final bool shouldRetry =
        err.response?.statusCode == 401 &&
        !_isPublic(options) &&
        options.extra[_retriedKey] != true &&
        _session.isAuthenticated;
    if (!shouldRetry) return handler.next(err);

    // Another request may already have refreshed while this one was in flight.
    final AuthTokens? current = _session.tokens;
    final AuthTokens? tokens =
        current != null && !_usedToken(options, current.accessToken)
        ? current
        : await _refresh();
    if (tokens == null) return handler.next(err);

    try {
      options.extra[_retriedKey] = true;
      _setBearer(options, tokens.accessToken);
      handler.resolve(await _plainDio.fetch<dynamic>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<AuthTokens?> _refresh() =>
      _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<AuthTokens?> _doRefresh() async {
    final AuthTokens? current = _session.tokens;
    if (current == null) return null;
    try {
      final Response<dynamic> response = await _plainDio.post<dynamic>(
        '/auth/refresh',
        data: RefreshTokenRequestModel(refreshToken: current.refreshToken)
            .toJson(),
      );
      final AuthTokens tokens = AuthTokensModel.fromJson(
        response.data as Map<String, dynamic>,
      );
      // The user may have logged out while the refresh was in flight.
      if (_session.tokens?.refreshToken != current.refreshToken) return null;
      await _session.save(tokens);
      return tokens;
    } on DioException catch (error) {
      final int? status = error.response?.statusCode;
      if (status == 400 || status == 401) {
        await _session.clear(expired: true);
      }
      return null;
    } catch (error) {
      debugPrint('Token refresh failed: $error');
      return null;
    }
  }

  bool _isPublic(RequestOptions options) =>
      _publicPathPrefixes.any(options.path.startsWith);

  bool _usedToken(RequestOptions options, String accessToken) =>
      options.headers['Authorization'] == 'Bearer $accessToken';

  void _setBearer(RequestOptions options, String accessToken) =>
      options.headers['Authorization'] = 'Bearer $accessToken';
}