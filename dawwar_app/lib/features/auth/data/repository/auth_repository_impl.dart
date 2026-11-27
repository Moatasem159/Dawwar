import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/core/api/error_handler.dart';
import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/features/auth/data/model/auth_response_model.dart';
import 'package:dawwar_app/features/auth/data/model/refresh_token_request_model.dart';
import 'package:dawwar_app/features/auth/data/model/request_otp_response_model.dart';
import 'package:dawwar_app/features/auth/data/model/user_data_model.dart';
import 'package:dawwar_app/features/auth/data/sources/local/auth_local_data_source.dart';
import 'package:dawwar_app/features/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_data.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter/foundation.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final AuthLocalDataSource _localDataSource;
  final AuthSession _authSession;

  const AuthRepositoryImpl(
    this._authRemoteDataSource,
    this._authSession,
    this._localDataSource,
  );

  @override
  Future<ApiResult<RequestOtpResponse>> login(
    RequestOtpRequest requestOtpRequest,
  ) async {
    try {
      final RequestOtpResponseModel response = await _authRemoteDataSource
          .login(.fromEntity(requestOtpRequest));
      return .success(response);
    } catch (error) {
      return .failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<AuthResponse>> verifyOtp(
    VerifyOtpRequest verifyOtpRequest,
  ) async {
    try {
      final AuthResponseModel response = await _authRemoteDataSource.verifyOtp(
        .fromEntity(verifyOtpRequest),
      );
      await _authSession.save(response.tokens);
      await _localDataSource.cacheUser(response.userData as UserDataModel);
      return .success(response);
    } catch (error) {
      return .failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<ApiResult<UserData>> createUser(
    CreateUserRequest createUserRequest,
  ) async {
    try {
      final UserDataModel response = await _authRemoteDataSource.createUser(
        .fromEntity(createUserRequest),
      );
      await _localDataSource.cacheUser(response);
      return .success(response);
    } catch (error) {
      return .failure(ErrorHandler.handle(error));
    }
  }

  @override
  Future<void> logout() async {
    final String? refreshToken = _authSession.tokens?.refreshToken;
    await _authSession.clear();
    if (refreshToken == null) return;
    try {
      await _authRemoteDataSource.logout(
        RefreshTokenRequestModel(refreshToken: refreshToken),
      );
    } catch (error) {
      debugPrint('Server logout failed: $error');
    }
  }
}