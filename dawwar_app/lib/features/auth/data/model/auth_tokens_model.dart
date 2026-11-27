import 'package:dawwar_app/features/auth/domain/entity/auth_tokens.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_tokens_model.g.dart';

@JsonSerializable()
@IsoDurationToExpiryConverter()
class AuthTokensModel extends AuthTokens {
  const new({
    required super.accessToken,
    required super.refreshToken,
    required super.accessTokenExpiresIn,
    required super.refreshTokenExpiresIn,
  });

  factory AuthTokensModel.fromJson(Map<String, dynamic> json) =>
      _$AuthTokensModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuthTokensModelToJson(this);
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

  /// Formats a [Duration] as an ISO 8601 duration that [parse] accepts
  /// (days, hours, minutes and seconds only).
  static String format(Duration d) {
    final days = d.inDays;
    final hours = d.inHours.remainder(24);
    final minutes = d.inMinutes.remainder(60);
    final ms = d.inMilliseconds.remainder(60000);

    final time = StringBuffer();
    if (hours > 0) time.write('${hours}H');
    if (minutes > 0) time.write('${minutes}M');
    if (ms > 0) {
      final seconds = ms % 1000 == 0
          ? '${ms ~/ 1000}'
          : (ms / 1000).toStringAsFixed(3).replaceFirst(RegExp(r'0+$'), '');
      time.write('${seconds}S');
    }

    final buffer = StringBuffer('P');
    if (days > 0) buffer.write('${days}D');
    if (time.isNotEmpty) buffer.write('T$time');

    // Zero duration: "P" alone isn't a meaningful ISO duration.
    return buffer.length == 1 ? 'PT0S' : buffer.toString();
  }

  @override
  DateTime fromJson(String json) => DateTime.now().add(parse(json));

  @override
  String toJson(DateTime object) {
    final remaining = object.difference(DateTime.now());
    return format(remaining.isNegative ? Duration.zero : remaining);
  }
}