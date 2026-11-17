import 'package:dawwar_app/app.dart';
import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const Dawwar(
      theme: AppTheme(),
      appLocalizationsSetup: AppLocalizationsSetup(),
    ),
  );
}