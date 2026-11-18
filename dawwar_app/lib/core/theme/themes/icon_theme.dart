part of '../app_theme.dart';

class _IconTheme {
  const _IconTheme();

  static IconThemeData get light => const IconThemeData(
    applyTextScaling: true,
    color: LightColors.textPrimary,
  );

  static IconThemeData get dark => const IconThemeData(
    applyTextScaling: true,
    color: DarkColors.textPrimary,
  );
}