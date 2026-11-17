import 'package:dawwar_app/core/l10n/app_localizations_setup.dart';
import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class Dawwar extends StatelessWidget {
  final AppTheme theme;
  final AppLocalizationsSetup appLocalizationsSetup;

  const Dawwar({
    super.key,
    required this.theme,
    required this.appLocalizationsSetup,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale("ar"),
      themeMode: .dark,
      darkTheme: theme.darkTheme,
      scrollBehavior: const ScrollBehavior().copyWith(overscroll: false),
      supportedLocales: appLocalizationsSetup.supportedLocales,
      localizationsDelegates: appLocalizationsSetup.delegates,
      localeResolutionCallback: appLocalizationsSetup.localeResolutionCallback,
      home: Scaffold(),
    );
  }
}