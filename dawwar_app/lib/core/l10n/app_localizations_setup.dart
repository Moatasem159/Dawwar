import 'package:dawwar_app/core/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class AppLocalizationsSetup {
  const AppLocalizationsSetup();

  Iterable<Locale> get supportedLocales => [
    const Locale('ar'),
    const Locale('en'),
  ];

  Locale? localeResolutionCallback(
    Locale? locale,
    Iterable<Locale>? supportedLocales,
  ) {
    for (Locale supportedLocale in supportedLocales!) {
      if (supportedLocale.languageCode == locale!.languageCode &&
          supportedLocale.countryCode == locale.countryCode) {
        return supportedLocale;
      }
    }
    return supportedLocales.first;
  }

  Iterable<LocalizationsDelegate<dynamic>> get delegates => [
    ...AppLocalizations.localizationsDelegates,
    ...GlobalMaterialLocalizations.delegates,
  ];
}