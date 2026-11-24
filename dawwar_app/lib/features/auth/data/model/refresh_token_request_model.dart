import 'package:dawwar_app/features/auth/domain/entity/refresh_token_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'refresh_token_request_model.g.dart';

@JsonSerializable(createFactory: false)
class RefreshTokenRequestModel extends RefreshTokenRequest {
  const new({required super.refreshToken});

  Map<String, dynamic> toJson() => _$RefreshTokenRequestModelToJson(this);
}