import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:json_annotation/json_annotation.dart';
part 'request_otp_request_model.g.dart';

@JsonSerializable(createFactory: false)
class RequestOtpRequestModel extends RequestOtpRequestBody {
  const new({required super.countryCode, required super.phoneNumber});

  Map<String, dynamic> toJson() =>_$RequestOtpRequestModelToJson(this);
}