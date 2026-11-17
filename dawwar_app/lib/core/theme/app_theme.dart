import 'package:material_ui/material_ui.dart';

final class AppTheme {
  const AppTheme();

  ThemeData get darkTheme => ThemeData(
    brightness: .dark,

  );

  ThemeData get lightTheme => ThemeData(
    brightness: .light,

  );
}