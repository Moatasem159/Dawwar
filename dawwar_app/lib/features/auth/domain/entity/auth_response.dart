import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_credential.dart';
import 'package:equatable/equatable.dart';

class AuthResponse extends Equatable {
  final AuthTokens tokens;
  final UserCredential user;

  const new({required this.tokens, required this.user});

  @override
  List<Object?> get props => [tokens, user];
}