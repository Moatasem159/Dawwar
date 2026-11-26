import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'verify_otp_request_model.g.dart';

@JsonSerializable(createFactory: false)
class VerifyOtpRequestModel extends VerifyOtpRequest {
  const new({
    required super.countryCode,
    required super.phoneNumber,
    required super.otp,
  });

  factory VerifyOtpRequestModel.fromEntity(VerifyOtpRequest entity) =>
      VerifyOtpRequestModel(
        otp: entity.otp,
        phoneNumber: entity.phoneNumber,
        countryCode: entity.countryCode,
      );

  Map<String, dynamic> toJson() => _$VerifyOtpRequestModelToJson(this);
}