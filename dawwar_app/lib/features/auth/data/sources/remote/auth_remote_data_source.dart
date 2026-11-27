import 'package:dawwar_app/features/auth/data/model/auth_response_model.dart';
import 'package:dawwar_app/features/auth/data/model/create_user_request_model.dart';
import 'package:dawwar_app/features/auth/data/model/refresh_token_request_model.dart';
import 'package:dawwar_app/features/auth/data/model/request_otp_request_model.dart';
import 'package:dawwar_app/features/auth/data/model/request_otp_response_model.dart';
import 'package:dawwar_app/features/auth/data/model/user_data_model.dart';
import 'package:dawwar_app/features/auth/data/model/verify_otp_request_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_remote_data_source.g.dart';

@lazySingleton
@RestApi()
abstract interface class AuthRemoteDataSource {
  @factoryMethod
  factory AuthRemoteDataSource(Dio dio) = _AuthRemoteDataSource;

  @POST('/auth/login')
  Future<RequestOtpResponseModel> login(
    @Body() RequestOtpRequestModel requestOtpRequestModel,
  );

  @POST("/auth/verify")
  Future<AuthResponseModel> verifyOtp(
    @Body() VerifyOtpRequestModel verifyOtpRequestModel,
  );

  @POST("/auth/createUser")
  Future<UserDataModel> createUser(
    @Body() CreateUserRequestModel createUserRequestModel,
  );

  @POST('/auth/logout')
  Future<void> logout(
    @Body() RefreshTokenRequestModel refreshTokenRequestModel,
  );
}