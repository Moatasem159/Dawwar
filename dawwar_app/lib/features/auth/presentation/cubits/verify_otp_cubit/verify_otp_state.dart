part of 'verify_otp_cubit.dart';

sealed class VerifyOtpState extends Equatable {
  const VerifyOtpState();
  @override
  List<Object> get props => [];
}

final class VerifyOtpInitial extends VerifyOtpState {

}
final class VerifySignupOtpLoading extends VerifyOtpState {}

final class VerifySignupOtpSuccess extends VerifyOtpState {
  final AuthResponse data;

  const VerifySignupOtpSuccess(this.data);
  @override
  List<Object> get props => [data];
}

final class VerifySignupOtpError extends VerifyOtpState {
  final String error;

  const VerifySignupOtpError(this.error);
  @override
  List<Object> get props => [error];
}