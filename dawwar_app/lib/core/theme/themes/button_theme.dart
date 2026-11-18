part of '../app_theme.dart';

class _ButtonTheme {
  const _ButtonTheme();

  static const OutlinedBorder _shape = RoundedSuperellipseBorder(
    borderRadius: .all(.circular(12)),
  );
  static const double _elevation = 10;
  static const TextStyle _textStyle = TextStyle(
    fontSize: 14,
    fontFamily: AppFontFamily.iBMSansArabic,
    fontWeight: .bold,
  );
  static const Color _foreground = DarkColors.appBackground;

  static ElevatedButtonThemeData get light => const ElevatedButtonThemeData(
    style: ButtonStyle(
      textStyle: WidgetStatePropertyAll(_textStyle),
      visualDensity: .standard,
      padding: WidgetStatePropertyAll(.zero),
      elevation: WidgetStatePropertyAll(_elevation),
      backgroundColor: WidgetStatePropertyAll(DarkColors.primary),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(48)),
      shape: WidgetStatePropertyAll(_shape),
      foregroundColor: WidgetStatePropertyAll(_foreground),
      overlayColor: WidgetStatePropertyAll(LightColors.light),
    ),
  );

  static ElevatedButtonThemeData get dark => const ElevatedButtonThemeData(
    style: ButtonStyle(
      textStyle: WidgetStatePropertyAll(_textStyle),
      visualDensity: .standard,
      padding: WidgetStatePropertyAll(.zero),
      elevation: WidgetStatePropertyAll(_elevation),
      backgroundColor: WidgetStatePropertyAll(DarkColors.primary),
      fixedSize: WidgetStatePropertyAll(Size.fromHeight(48)),
      shape: WidgetStatePropertyAll(_shape),
      foregroundColor: WidgetStatePropertyAll(_foreground),
      overlayColor: WidgetStatePropertyAll(DarkColors.light),
    ),
  );
}