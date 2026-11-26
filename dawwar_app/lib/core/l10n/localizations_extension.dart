import 'package:dawwar_app/core/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

extension LocalizationExtensions on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  Locale get currentLocale => Localizations.localeOf(this);
  String get languageCode => Localizations.localeOf(this).languageCode;

  String get currentLocaleString =>
      Localizations.localeOf(this).toLanguageTag();

}
extension LocaleName on Locale {
  String get nativeName => switch (languageCode) {
    'ar' => 'العربية',
    'en' => 'English',
    _ => languageCode.toUpperCase(),
  };
}
extension LocaleFlag on Locale {
static const _languageToCountry = {
  'ar': 'EG',
  'en': 'GB',
};

/// Country code from the locale, or a fallback guessed from the language.
String? get resolvedCountryCode {
  final country = countryCode;
  if (country != null && country.isNotEmpty) return country.toUpperCase();
  return _languageToCountry[languageCode.toLowerCase()];
}

/// Emoji flag, e.g. 🇪🇬. Falls back to 🏳️ if no country is found.
String get flag {
  final code = resolvedCountryCode;
  if (code == null || code.length != 2) return '🏳️';
  const base = 0x1F1E6 - 0x41;
  return String.fromCharCodes(code.codeUnits.map((c) => c + base));
}
}