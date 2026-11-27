import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/features/auth/data/sources/local/auth_local_data_source.dart';
import 'package:dawwar_app/features/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:dawwar_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_data.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
abstract interface class AuthRepository {
  @factoryMethod
  const factory AuthRepository(
    AuthRemoteDataSource authRemoteDataSource,
    AuthSession authSession,
    AuthLocalDataSource localDataSource,
  ) = AuthRepositoryImpl;

  Future<ApiResult<RequestOtpResponse>> login(
    RequestOtpRequest requestOtpRequest,
  );

  Future<ApiResult<AuthResponse>> verifyOtp(VerifyOtpRequest verifyOtpRequest);

  Future<ApiResult<UserData>> createUser(CreateUserRequest createUserRequest);

  /// Clears the local session first so logout works offline.
  Future<void> logout();
}