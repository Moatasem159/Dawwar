part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const new();

  @override
  List<Object> get props => [];
}

final class LoginInitial extends LoginState {
  const new();
}

final class RequestOtpLoading extends LoginState {
  const new();
}

final class RequestOtpSuccess extends LoginState {
  final bool isResend;
  final RequestOtpResponse data;

  const new(this.data, {required this.isResend});

  @override
  List<Object> get props => [data];
}

final class RequestOtpError extends LoginState {
  final String message;

  const new(this.message);

  @override
  List<Object> get props => [message];
}