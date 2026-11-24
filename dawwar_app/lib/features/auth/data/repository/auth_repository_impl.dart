import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/features/auth/data/sources/remote/auth_remote_data_source.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _authRemoteDataSource;
  final AuthSession _authSession;

  const AuthRepositoryImpl(this._authRemoteDataSource, this._authSession);

  @override
  Future<ApiResult<RequestOtpResponse>> login(
    RequestOtpRequest requestOtpRequest,
  ) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<ApiResult<AuthResponse>> verifyOtp(VerifyOtpRequest verifyOtpRequest) {
    // TODO: implement verifyOtp
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }
}