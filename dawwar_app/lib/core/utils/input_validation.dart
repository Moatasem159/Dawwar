
import 'package:dawwar_app/core/l10n/app_localizations.dart';

class InputValidator {
  static String? Function(String?) phoneValidator(AppLocalizations l10n) {
    return (String? value) {
      if (value == null || value.trim().isEmpty) {
        return l10n.phoneRequired;
      }

      return null;
    };
  }
}