import 'package:equatable/equatable.dart';

class RefreshTokenRequest extends Equatable {
  final String refreshToken;

  const new({required this.refreshToken});

  @override
  List<Object?> get props => [refreshToken];
}