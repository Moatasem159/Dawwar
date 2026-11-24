import 'package:dawwar_app/features/auth/domain/entity/user_credential.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_credential_model.g.dart';

@JsonSerializable(createToJson: false)
class UserCredentialModel extends UserCredential {
  const new({required super.phoneNumber, required super.displayName});

  factory UserCredentialModel.fromJson(Map<String, dynamic> json) =>
      _$UserCredentialModelFromJson(json);
}