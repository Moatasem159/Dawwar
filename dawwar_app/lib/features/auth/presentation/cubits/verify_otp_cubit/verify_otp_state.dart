part of 'verify_otp_cubit.dart';

sealed class VerifyOtpState extends Equatable {
  const VerifyOtpState();
  @override
  List<Object> get props => [];
}

final class VerifyOtpInitial extends VerifyOtpState {

}
final class VerifyOtpLoading extends VerifyOtpState {}

final class VerifyOtpSuccess extends VerifyOtpState {
  final AuthResponse data;

  const VerifyOtpSuccess(this.data);
  @override
  List<Object> get props => [data];
}

final class VerifyOtpError extends VerifyOtpState {
  final String error;

  const VerifyOtpError(this.error);
  @override
  List<Object> get props => [error];
}