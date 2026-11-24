import 'package:dawwar_app/app.dart';
import 'package:dawwar_app/core/auth/auth_session.dart';
import 'package:dawwar_app/core/di/dependency_injection.dart';
import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await setupConfiguration();
  runApp(
    Dawwar(
      router: AppRouter(GetIt.I.get<AuthSession>()),
      theme: const AppTheme(),
      appLocalizationsSetup: const AppLocalizationsSetup(),
    ),
  );
}