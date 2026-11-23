part of '../app_theme.dart';

class _ButtonTheme {
  const _ButtonTheme();

  static const OutlinedBorder _shape = RoundedSuperellipseBorder(
    borderRadius: .all(.circular(12)),
  );
  static final WidgetStateProperty<double> _elevation =
      WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return 0;
        }
        return 10;
      });
  static const TextStyle _textStyle = TextStyle(
    fontSize: 14,
    fontFamily: AppFontFamily.iBMSansArabic,
    fontWeight: .bold,
  );

  static ElevatedButtonThemeData get light => ElevatedButtonThemeData(
    style: ButtonStyle(
      textStyle: const WidgetStatePropertyAll(_textStyle),
      visualDensity: .standard,
      padding: const WidgetStatePropertyAll(.zero),
      elevation: _elevation,
      fixedSize: const WidgetStatePropertyAll(Size.fromHeight(48)),
      shape: const WidgetStatePropertyAll(_shape),
      animationDuration: const Duration(milliseconds: 500),
      overlayColor: const WidgetStatePropertyAll(DarkColors.light),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return LightColors.cardBackground;
        }
        return DarkColors.primary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return DarkColors.textMuted;
        }
        return LightColors.onPrimary;
      }),
    ),
  );

  static ElevatedButtonThemeData get dark => ElevatedButtonThemeData(
    style: ButtonStyle(
      textStyle: const WidgetStatePropertyAll(_textStyle),
      visualDensity: .standard,
      padding: const WidgetStatePropertyAll(.zero),
      elevation: _elevation,
      fixedSize: const WidgetStatePropertyAll(Size.fromHeight(48)),
      shape: const WidgetStatePropertyAll(_shape),
      animationDuration: const Duration(milliseconds: 500),
      overlayColor: const WidgetStatePropertyAll(DarkColors.light),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return DarkColors.cardBackground;
        }
        return DarkColors.primary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return DarkColors.textMuted;
        }
        return DarkColors.appBackground;
      }),
    ),
  );
}