import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_data.dart';
import 'package:equatable/equatable.dart';

class AuthResponse extends Equatable {
  final AuthTokens tokens;
  final UserData userData;

  const new({required this.tokens, required this.userData});

  bool get isNew => userData.displayName == null;

  @override
  List<Object?> get props => [tokens, userData];
}