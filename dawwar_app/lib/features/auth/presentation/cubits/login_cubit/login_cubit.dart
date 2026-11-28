import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:dawwar_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase _loginUsecase;

  new(this._loginUsecase) : super(const LoginInitial());

  Future<void> login(
    RequestOtpRequest requestOtpRequest, [
    bool isResend = false,
  ]) async {
    if (state is RequestOtpLoading) return;
    emit(const RequestOtpLoading());
    final ApiResult<RequestOtpResponse> result = await _loginUsecase(
      requestOtpRequest,
    );
    result.when(
      success: (response) =>
          emit(RequestOtpSuccess(response, isResend: isResend)),
      failure: (error) => emit(RequestOtpError(error.message)),
    );
  }
}