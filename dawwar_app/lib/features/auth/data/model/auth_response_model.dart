import 'package:dawwar_app/features/auth/data/model/auth_tokens_model.dart';
import 'package:dawwar_app/features/auth/data/model/user_credential_model.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_response.dart';
import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:dawwar_app/features/auth/domain/entity/user_credential.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response_model.g.dart';

@JsonSerializable(createToJson: false)
@AuthTokenConverter()
@UserCredentialConverter()
class AuthResponseModel extends AuthResponse {
  const new({required super.tokens, required super.user});


  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
}

class AuthTokenConverter
    implements JsonConverter<AuthTokens, Map<String, dynamic>> {
  const AuthTokenConverter();

  @override
  AuthTokens fromJson(Map<String, dynamic> json) =>
      AuthTokensModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(AuthTokens object) => throw UnimplementedError();
}

class UserCredentialConverter
    implements JsonConverter<UserCredential, Map<String, dynamic>> {
  const UserCredentialConverter();

  @override
  UserCredential fromJson(Map<String, dynamic> json) =>
      UserCredentialModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(UserCredential object) =>
      throw UnimplementedError();
}