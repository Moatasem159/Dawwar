import 'package:equatable/equatable.dart';

class AuthTokens extends Equatable {
  final String accessToken;
  final String refreshToken;
  final DateTime accessTokenExpiresIn;
  final DateTime refreshTokenExpiresIn;

  const new({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenExpiresIn,
    required this.refreshTokenExpiresIn,
  });
  bool get isRefreshTokenExpired =>
      !DateTime.now().isBefore(refreshTokenExpiresIn);

  bool accessTokenExpiresWithin(Duration margin) =>
      !DateTime.now().add(margin).isBefore(accessTokenExpiresIn);
  @override
  List<Object?> get props => [
    accessToken,
    refreshToken,
    accessTokenExpiresIn,
    refreshTokenExpiresIn,
  ];
}