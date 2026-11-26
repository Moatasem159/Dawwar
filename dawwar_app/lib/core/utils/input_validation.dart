import 'package:dawwar_app/core/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';

import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class InputValidator {
  static String? Function(String?) phoneValidator({
    required AppLocalizations l10n,
    required ValueGetter<String> defaultCountry,
  }) {
    return (String? value) {
      if (value == null || value.trim().isEmpty) {
        return l10n.phoneRequired;
      }

      try {
        final phone = PhoneNumber.parse(
          value.trim(),
          destinationCountry: defaultCountry().toIsoCode(),
        );

        if (!phone.isValid(type: .mobile)) {
          return l10n.invalidPhoneNumber(defaultCountry());
        }
      } on PhoneNumberException {
        return l10n.invalidPhoneNumber(defaultCountry());
      }

      return null;
    };
  }
}

extension IsoCodeExtension on String {
  IsoCode? toIsoCode() {
    final code = trim().toUpperCase();
    return IsoCode.values.where((e) => e.name == code).firstOrNull;
  }
}