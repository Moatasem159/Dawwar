import 'package:equatable/equatable.dart';

class VerifyOtpRequest extends Equatable {
  final String countryCode;
  final String phoneNumber;
  final String otp;

  const new({
    required this.countryCode,
    required this.phoneNumber,
    required this.otp,
  });
  @override
  List<Object?> get props => [countryCode,phoneNumber,otp];
}