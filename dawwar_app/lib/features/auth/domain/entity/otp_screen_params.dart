import 'package:equatable/equatable.dart';

class OtpScreenParams extends Equatable {
  final String phoneNumber;
  final String dialCode;
  final String countryCode;
  final int expiresInSeconds;

  const OtpScreenParams({
    required this.phoneNumber,
    required this.dialCode,
    required this.expiresInSeconds,
    required this.countryCode,
  });

  String get completePhoneNumber => "$dialCode$phoneNumber";

  @override
  List<Object?> get props => [
    phoneNumber,
    dialCode,
    expiresInSeconds,
    countryCode,
  ];
}