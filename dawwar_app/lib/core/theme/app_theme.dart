import 'package:dawwar_app/core/theme/colors/dark_colors.dart';
import 'package:dawwar_app/core/theme/colors/light_colors.dart';
import 'package:material_ui/material_ui.dart';

part 'themes/color_scheme.dart';

final class AppTheme {
  const AppTheme();

  ThemeData get lightTheme =>
      ThemeData(brightness: .light, colorScheme: _ColorScheme.light);

  ThemeData get darkTheme =>
      ThemeData(brightness: .dark, colorScheme: _ColorScheme.dark);
}