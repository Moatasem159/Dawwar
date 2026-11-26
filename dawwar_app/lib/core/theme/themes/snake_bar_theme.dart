part of '../app_theme.dart';

class _SnackBarTheme {
  const _SnackBarTheme();

  static SnackBarThemeData get light => SnackBarThemeData(
    elevation: 6,
    backgroundColor: LightColors.cardBackground,
    contentTextStyle: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: AppFontFamily.iBMSansArabic,
      color: LightColors.textPrimary,
    ),
    behavior: .floating,
    dismissDirection: .horizontal,
    shape: RoundedRectangleBorder(borderRadius: .circular(6)),
  );

  static SnackBarThemeData get dark => SnackBarThemeData(
    elevation: 6,
    backgroundColor: DarkColors.cardBackground,
    contentTextStyle: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: AppFontFamily.iBMSansArabic,
      color: DarkColors.textPrimary,
    ),
    behavior: .floating,
    dismissDirection: .horizontal,
    shape: RoundedRectangleBorder(borderRadius: .circular(6)),
  );
}