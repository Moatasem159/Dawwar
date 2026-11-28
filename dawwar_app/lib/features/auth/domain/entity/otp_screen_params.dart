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

  const OtpScreenParams.empty({
    this.phoneNumber="",
    this.dialCode="",
    this.expiresInSeconds=0,
    this.countryCode="",
  });
  OtpScreenParams empty() {
    return OtpScreenParams(
      phoneNumber: phoneNumber,
      dialCode: dialCode,
      expiresInSeconds: 0,
      countryCode: countryCode,
    );
  }

  String get completePhoneNumber => "$dialCode$phoneNumber";

  @override
  List<Object?> get props => [
    phoneNumber,
    dialCode,
    expiresInSeconds,
    countryCode,
  ];
}