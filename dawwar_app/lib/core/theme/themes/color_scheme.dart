part of '../app_theme.dart';

class _ColorScheme {
  const _ColorScheme();

  static ColorScheme get light => ColorScheme.fromSeed(
    brightness: .light,
    seedColor: LightColors.primary,
    primary: LightColors.primary,
    onPrimary: LightColors.onPrimary,
    secondary: LightColors.light,
    surface: LightColors.appBackground,
    onSurface: LightColors.textPrimary,
    surfaceContainer: LightColors.cardBackground,
    outline: LightColors.outline,
    error: LightColors.danger,
  );

  static ColorScheme get dark => ColorScheme.fromSeed(
    brightness: .dark,
    seedColor: DarkColors.primary,
    primary: DarkColors.primary,
    onPrimary: DarkColors.appBackground,
    secondary: DarkColors.light,
    surface: DarkColors.appBackground,
    onSurface: DarkColors.textPrimary,
    surfaceContainer: DarkColors.cardBackground,
    outline: DarkColors.outline,
    error: DarkColors.danger,
  );
}