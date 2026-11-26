part of '../app_theme.dart';

class _RadioTheme {
  const _RadioTheme();

  static RadioThemeData get light => RadioThemeData(
    materialTapTargetSize: .shrinkWrap,
    visualDensity: .compact,
    fillColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? LightColors.primary
          : LightColors.strongBorder,
    ),
  );

  static RadioThemeData get dark => RadioThemeData(
    materialTapTargetSize: .shrinkWrap,
    visualDensity: .compact,
    fillColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? DarkColors.primary
          : DarkColors.strongBorder,
    ),
  );
}