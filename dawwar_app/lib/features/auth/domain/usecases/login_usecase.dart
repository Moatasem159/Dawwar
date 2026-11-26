import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:dawwar_app/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUsecase {
  final AuthRepository _authRepository;

  const LoginUsecase(this._authRepository);

  Future<ApiResult<RequestOtpResponse>> call(
    RequestOtpRequest requestOtpRequest,
  ) async => await _authRepository.login(requestOtpRequest);
}