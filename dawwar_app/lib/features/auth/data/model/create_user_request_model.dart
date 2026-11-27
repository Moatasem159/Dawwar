import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_user_request_model.g.dart';

@JsonSerializable(createFactory: false)
class CreateUserRequestModel extends CreateUserRequest {
  const new({
    required super.countryCode,
    required super.phoneNumber,
    required super.name,
    required super.email,
  });

  factory CreateUserRequestModel.fromEntity(CreateUserRequest entity) =>
      CreateUserRequestModel(
        phoneNumber: entity.phoneNumber,
        countryCode: entity.countryCode,
        email: entity.email,
        name: entity.name,
      );

  Map<String, dynamic> toJson() => _$CreateUserRequestModelToJson(this);
}