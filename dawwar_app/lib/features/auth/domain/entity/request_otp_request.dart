import 'package:equatable/equatable.dart';

class RequestOtpRequestBody extends Equatable {
  final String countryCode;
  final String phoneNumber;

  const new({required this.countryCode, required this.phoneNumber});

  @override
  List<Object?> get props => [countryCode,phoneNumber];
}