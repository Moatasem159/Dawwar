import 'package:equatable/equatable.dart';

class RequestOtpResponse extends Equatable {
  final String message;
  final int expiresInSeconds;

  const new({required this.message, required this.expiresInSeconds});

  @override
  List<Object?> get props => [message, expiresInSeconds];
}