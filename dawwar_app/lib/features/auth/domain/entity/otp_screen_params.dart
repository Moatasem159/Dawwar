import 'package:equatable/equatable.dart';

class OtpScreenParams extends Equatable {
  final String phoneNumber;
  final String dialCode;
  final int expiresInSeconds;

  const OtpScreenParams({
    required this.phoneNumber,
    required this.dialCode,
    required this.expiresInSeconds,
  });

  String get completePhoneNumber => "$dialCode$phoneNumber";

  @override
  List<Object?> get props => [phoneNumber, dialCode,expiresInSeconds];
}