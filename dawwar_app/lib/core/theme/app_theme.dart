import 'package:dawwar_app/core/theme/colors/dark_colors.dart';
import 'package:dawwar_app/core/theme/colors/light_colors.dart';
import 'package:dawwar_app/core/theme/fonts/app_font_family.dart';
import 'package:dawwar_app/core/theme/themes/text_theme.dart';
import 'package:dawwar_app/core/theme/themes/theme_extension.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

part 'themes/color_scheme.dart';

part 'themes/button_theme.dart';

part 'themes/icon_theme.dart';

part 'themes/input_decoration_theme.dart';

part 'themes/card_theme.dart';

part 'themes/search_bar_theme.dart';

part 'themes/snake_bar_theme.dart';

part 'themes/bottom_sheet_theme.dart';

part 'themes/check_box_theme.dart';
part 'themes/progress_indicator_theme.dart';
part 'themes/radio_theme.dart';

final class AppTheme {
  const AppTheme();

  ThemeData get lightTheme => ThemeData(
    brightness: .light,
    fontFamily: AppFontFamily.iBMSansArabic,
    colorScheme: _ColorScheme.light,
    iconTheme: _IconTheme.light,
    textTheme: AppTextTheme.textTheme,
    elevatedButtonTheme: _ButtonTheme.light,
    cardTheme: _CardTheme.light,
    inputDecorationTheme: _InputDecorationTheme.light,
    searchBarTheme: _SearchBarTheme.light,
    bottomSheetTheme: _BottomSheetTheme.light,
    checkboxTheme: _CheckBoxTheme.light,
    snackBarTheme: _SnackBarTheme.light,
    progressIndicatorTheme: _ProgressIndicatorTheme.light,
    radioTheme: _RadioTheme.light,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: LightColors.primary,
    ),
    extensions: [
      BorderColors(
        normal: LightColors.defaultBorder,
        strong: LightColors.strongBorder,
      ),
      TextColors(
        primary: LightColors.textPrimary,
        secondary: LightColors.textSecondary,
        error: LightColors.error,
      ),
    ],
  );

  ThemeData get darkTheme => ThemeData(
    brightness: .dark,
    fontFamily: AppFontFamily.iBMSansArabic,
    colorScheme: _ColorScheme.dark,
    iconTheme: _IconTheme.dark,
    textTheme: AppTextTheme.textTheme,
    elevatedButtonTheme: _ButtonTheme.dark,
    cardTheme: _CardTheme.dark,
    inputDecorationTheme: _InputDecorationTheme.dark,
    searchBarTheme: _SearchBarTheme.dark,
    bottomSheetTheme: _BottomSheetTheme.dark,
    checkboxTheme: _CheckBoxTheme.dark,
    snackBarTheme: _SnackBarTheme.dark,
    progressIndicatorTheme: _ProgressIndicatorTheme.dark,
    radioTheme: _RadioTheme.dark,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: DarkColors.primary,
    ),
    extensions: [
      BorderColors(
        normal: DarkColors.defaultBorder,
        strong: DarkColors.strongBorder,
      ),
      TextColors(
        primary: DarkColors.textPrimary,
        secondary: DarkColors.textSecondary,
        error: DarkColors.error,
      ),
    ],
  );

  static SystemUiOverlayStyle systemOverlayStyle(BuildContext context) =>
      context.isDark
      ? SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: DarkColors.appBackground,
          systemNavigationBarColor: DarkColors.appBackground,
          statusBarBrightness: .light,
          statusBarIconBrightness: .light,
          systemNavigationBarIconBrightness: .light,
        )
      : SystemUiOverlayStyle.light.copyWith(
          statusBarColor: LightColors.appBackground,
          systemNavigationBarColor: LightColors.appBackground,
          statusBarBrightness: .dark,
          statusBarIconBrightness: .dark,
          systemNavigationBarIconBrightness: .dark,
        );
}