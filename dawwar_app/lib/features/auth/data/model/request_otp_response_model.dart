import 'package:dawwar_app/features/auth/domain/entity/request_otp_response.dart';
import 'package:json_annotation/json_annotation.dart';
part 'request_otp_response_model.g.dart';
@JsonSerializable(createToJson: false)
class RequestOtpResponseModel extends RequestOtpResponse {
  const new({required super.message, required super.expiresInSeconds});

  factory RequestOtpResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RequestOtpResponseModelFromJson(json);
}