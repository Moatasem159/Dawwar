part of '../app_theme.dart';

class _SearchBarTheme {
  const _SearchBarTheme();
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
  static SearchBarThemeData get light => const SearchBarThemeData(
    elevation: WidgetStatePropertyAll(0),
    backgroundColor: WidgetStatePropertyAll(LightColors.cardBackground),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: .all(.circular(12)),
        side: BorderSide(color: LightColors.defaultBorder, width: 1),
      ),
    ),
    hintStyle: WidgetStatePropertyAll(_lightHintStyle)
  );

  static SearchBarThemeData get dark => const SearchBarThemeData(
    elevation: WidgetStatePropertyAll(0),
    backgroundColor: WidgetStatePropertyAll(DarkColors.cardBackground),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: .all(.circular(12)),
        side: BorderSide(color: DarkColors.defaultBorder, width: 1),
      ),
    ),
      hintStyle: WidgetStatePropertyAll(_darkHintStyle)
  );
}