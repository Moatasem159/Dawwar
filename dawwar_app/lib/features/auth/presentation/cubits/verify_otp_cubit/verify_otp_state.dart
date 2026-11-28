part of 'verify_otp_cubit.dart';

sealed class VerifyOtpState extends Equatable {
  const new();
  @override
  List<Object> get props => [];
}

final class VerifyOtpInitial extends VerifyOtpState {
  const new();
}
final class VerifyOtpLoading extends VerifyOtpState {
  const new();
}

final class VerifyOtpSuccess extends VerifyOtpState {
  final AuthResponse data;

  const new(this.data);
  @override
  List<Object> get props => [data];
}

final class VerifyOtpError extends VerifyOtpState {
  final String error;

  const new(this.error);
  @override
  List<Object> get props => [error];
}