import 'package:dawwar_app/core/theme/colors/dark_colors.dart';
import 'package:dawwar_app/core/theme/colors/light_colors.dart';
import 'package:dawwar_app/core/theme/theme_extension.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

part 'themes/color_scheme.dart';

final class AppTheme {
  const AppTheme();

  ThemeData get lightTheme =>
      ThemeData(brightness: .light, colorScheme: _ColorScheme.light);

  ThemeData get darkTheme =>
      ThemeData(brightness: .dark, colorScheme: _ColorScheme.dark);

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