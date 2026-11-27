import 'package:equatable/equatable.dart';

class UserData extends Equatable {
  final String phoneNumber;
  final String countryCode;
  final String? displayName;

  const new({
    required this.phoneNumber,
    required this.displayName,
    required this.countryCode,
  });

  @override
  List<Object?> get props => [phoneNumber, countryCode, displayName];
}