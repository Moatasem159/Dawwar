import 'package:dawwar_app/features/auth/domain/entity/user_data.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_data_model.g.dart';

@JsonSerializable()
class UserDataModel extends UserData {
  const new({
    required super.phoneNumber,
    required super.displayName,
    required super.countryCode,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataModelToJson(this);
}