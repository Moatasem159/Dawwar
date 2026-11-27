import 'package:equatable/equatable.dart';

class CreateUserRequest extends Equatable {
  final String countryCode;
  final String phoneNumber;
  final String? name;
  final String? email;

  const new({
    required this.countryCode,
    required this.phoneNumber,
    required this.name,
    required this.email,
  });

  @override
  List<Object?> get props => [countryCode, phoneNumber, name, email];
}