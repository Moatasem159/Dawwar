import 'package:equatable/equatable.dart';

class UserCredential extends Equatable {
  final String phoneNumber;
  final String? displayName;

  const new({required this.phoneNumber, required this.displayName});

  @override
  List<Object?> get props => [phoneNumber, displayName];
}