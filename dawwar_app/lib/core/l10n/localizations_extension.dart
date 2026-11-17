import 'package:dawwar_app/core/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

extension LocalizationExtensions on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  Locale get currentLocale => Localizations.localeOf(this);

  String get currentLocaleString =>
      Localizations.localeOf(this).toLanguageTag();
}