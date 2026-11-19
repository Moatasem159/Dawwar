part of '../app_theme.dart';

class _CardTheme {
  const _CardTheme();

  static const double _elevation = 6;

  static CardThemeData get light =>
      const CardThemeData(
        elevation: _elevation,
        color: LightColors.cardBackground,
        shape: RoundedSuperellipseBorder(
          side: .new(color: LightColors.defaultBorder),
          borderRadius: .all(.circular(12)),
        ),
      );

  static CardThemeData get dark =>
      const CardThemeData(
        elevation: _elevation,
        color: DarkColors.cardBackground,
        shape: RoundedSuperellipseBorder(
          side: .new(color: DarkColors.defaultBorder),
          borderRadius: .all(.circular(12)),
        ),
      );
}