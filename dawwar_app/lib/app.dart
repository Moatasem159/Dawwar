import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class Dawwar extends StatelessWidget {
  final AppTheme theme;
  final AppRouter router;
  final AppLocalizationsSetup appLocalizationsSetup;

  const Dawwar({
    super.key,
    required this.theme,
    required this.router,
    required this.appLocalizationsSetup,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      locale: const Locale("ar"),
      themeMode: .dark,
      theme: theme.lightTheme,
      darkTheme: theme.darkTheme,
      routerConfig: router.router,
      scrollBehavior: const ScrollBehavior().copyWith(overscroll: false),
      supportedLocales: appLocalizationsSetup.supportedLocales,
      localizationsDelegates: appLocalizationsSetup.delegates,
      localeResolutionCallback: appLocalizationsSetup.localeResolutionCallback,
    );
  }
}