part of '../app_theme.dart';

class _InputDecorationTheme {
  const _InputDecorationTheme();

  static const BorderRadius _focusedBorderRadius = .all(.circular(16));
  static const BorderRadius _borderRadius = .all(.circular(12));

  static const BorderSide _darkBorderSide = BorderSide(
    color: DarkColors.defaultBorder,
  );
  static const BorderSide _lightBorderSide = BorderSide(
    color: LightColors.defaultBorder,
  );
  static const BorderSide _lightErrorBorderSide = BorderSide(
    color: LightColors.danger,
  );
  static const BorderSide _darkErrorBorderSide = BorderSide(
    color: DarkColors.danger,
  );

  static const InputBorder _lightBorder = OutlineInputBorder(
    borderRadius: _borderRadius,
    borderSide: _lightBorderSide,
  );
  static const InputBorder _darkBorder = OutlineInputBorder(
    borderRadius: _borderRadius,
    borderSide: _darkBorderSide,
  );

  static const InputBorder _lightFocusedBorder = OutlineInputBorder(
    borderRadius: _focusedBorderRadius,
    borderSide: _lightBorderSide,
  );
  static const InputBorder _darkFocusedBorder = OutlineInputBorder(
    borderRadius: _focusedBorderRadius,
    borderSide: _darkBorderSide,
  );
  static const InputBorder _lightErrorBorder = OutlineInputBorder(
    borderRadius: _focusedBorderRadius,
    borderSide: _lightErrorBorderSide,
  );
  static const InputBorder _darkErrorBorder = OutlineInputBorder(
    borderRadius: _focusedBorderRadius,
    borderSide: _darkErrorBorderSide,
  );
  static const TextStyle _lightHintStyle = TextStyle(
    fontSize: 14,
    fontFamily: AppFontFamily.iBMSansArabic,
    color: LightColors.textMuted,
    fontWeight: .w300,
  );
  static const TextStyle _darkHintStyle = TextStyle(
    fontSize: 14,
    fontFamily: AppFontFamily.iBMSansArabic,
    color: LightColors.textMuted,
    fontWeight: .w300,
  );

  static InputDecorationTheme get light => const InputDecorationTheme(
    filled: true,
    fillColor: LightColors.cardBackground,
    border: _lightBorder,
    enabledBorder: _lightBorder,
    focusedBorder: _lightFocusedBorder,
    errorBorder: _lightErrorBorder,
    focusedErrorBorder: _lightErrorBorder,
    hintStyle: _lightHintStyle,
  );

  static InputDecorationTheme get dark => const InputDecorationTheme(
    filled: true,
    fillColor: DarkColors.cardBackground,
    border: _darkBorder,
    enabledBorder: _darkBorder,
    focusedBorder: _darkFocusedBorder,
    errorBorder: _darkErrorBorder,
    focusedErrorBorder: _darkErrorBorder,
    hintStyle: _darkHintStyle,
  );
}