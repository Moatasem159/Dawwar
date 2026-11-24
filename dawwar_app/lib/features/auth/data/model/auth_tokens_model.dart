import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_tokens_model.g.dart';

@JsonSerializable(createToJson: false)
@IsoDurationToExpiryConverter()
class AuthTokensModel extends AuthTokens{
  const new({
    required super.accessToken,
    required super.refreshToken,
    required super.accessTokenExpiresIn,
    required super.refreshTokenExpiresIn,
  });

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensModelFromJson(json);

  AuthTokens toAuthTokens() => AuthTokens.fromLifetimes(
    accessToken: accessToken,
    refreshToken: refreshToken,
    accessTokenExpiresIn: accessTokenExpiresIn,
    refreshTokenExpiresIn: refreshTokenExpiresIn,
  );
}
class IsoDurationToExpiryConverter implements JsonConverter<DateTime, String> {
  const IsoDurationToExpiryConverter();

  static final _regex = RegExp(
    r'^P(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+(?:\.\d+)?)S)?)?$',
  );

  static Duration parse(String iso) {
    final m = _regex.firstMatch(iso);
    if (m == null) throw FormatException('Invalid ISO 8601 duration', iso);
    return Duration(
      days: int.tryParse(m[1] ?? '') ?? 0,
      hours: int.tryParse(m[2] ?? '') ?? 0,
      minutes: int.tryParse(m[3] ?? '') ?? 0,
      milliseconds: ((double.tryParse(m[4] ?? '') ?? 0) * 1000).round(),
    );
  }

  @override
  DateTime fromJson(String json) => DateTime.now().add(parse(json));

  @override
  String toJson(DateTime object) => throw UnimplementedError();
}