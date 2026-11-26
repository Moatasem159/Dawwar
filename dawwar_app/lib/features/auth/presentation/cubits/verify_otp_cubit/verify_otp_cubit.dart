import 'package:dawwar_app/core/api/api_result.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'verify_otp_state.dart';

class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  final VerifySignupOtpUsecase _verifySignupOtpUsecase;

  new(this._verifySignupOtpUsecase) : super(VerifyOtpInitial());

  Future<void> verifyOtp(VerifyOtpRequest params) async {
    if (state is VerifySignupOtpLoading) return;
    emit(VerifySignupOtpLoading());
    final ApiResult<AuthResponse> result = await _verifySignupOtpUsecase(
      params,
    );
    result.when(
      success: (data) => emit(VerifySignupOtpSuccess(data)),
      failure: (error) => emit(VerifySignupOtpError(error.message)),
    );
  }
}