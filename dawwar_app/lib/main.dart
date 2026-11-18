import 'package:dawwar_app/app.dart';
import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    Dawwar(
      router: AppRouter(),
      theme: const AppTheme(),
      appLocalizationsSetup: const AppLocalizationsSetup(),
    ),
  );
}