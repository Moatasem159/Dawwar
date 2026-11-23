import 'package:equatable/equatable.dart';

class OtpScreenParams extends Equatable {
  final String phoneNumber;
  final String dialCode;

  const OtpScreenParams({required this.phoneNumber, required this.dialCode});

  String get completePhoneNumber => "$dialCode$phoneNumber";
  @override
  List<Object?> get props => [phoneNumber, dialCode];
}