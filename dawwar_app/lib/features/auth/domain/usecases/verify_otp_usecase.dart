import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class VerifySignupOtpUsecase {
  final AuthRepository _authRepository;

  const VerifySignupOtpUsecase(this._authRepository);

  Future<ApiResult<AuthResponse>> call(
    VerifyOtpRequest verifyOtpRequest,
  ) async => await _authRepository.verifyOtp(verifyOtpRequest);
}