part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

final class LoginInitial extends LoginState {}

final class RequestOtpLoading extends LoginState {}

final class RequestOtpSuccess extends LoginState {
  final RequestOtpResponse response;

  const new(this.response);

  @override
  List<Object> get props => [response];
}

final class RequestOtpError extends LoginState {
  final String message;

  const new(this.message);

  @override
  List<Object> get props => [message];
}