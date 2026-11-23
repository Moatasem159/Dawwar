import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/widgets/custom_check_box.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
class TermsAndPrivacyButton extends StatefulWidget {
  final void Function(bool? isChecked)? onCheck;
  const TermsAndPrivacyButton({super.key, this.onCheck});
  @override
  State<TermsAndPrivacyButton> createState() => _TermsAndPrivacyButtonState();
}

class _TermsAndPrivacyButtonState extends State<TermsAndPrivacyButton> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final String terms = l10n.allTerms;
    final String privacyPolicy = l10n.thePrivacyPolicy;
    final String agreement = l10n.termsAgreement(terms, privacyPolicy);
    final int termsStart = agreement.indexOf(terms);
    final int privacyStart = agreement.indexOf(privacyPolicy);
    return Row(
      children: [
        CustomCheckBox(onCheck: widget.onCheck),
        Text.rich(
          TextSpan(
            style: context.s12.medium.withColor(context.textColors.primary),
            children: [
              TextSpan(text: agreement.substring(0, termsStart)),
              TextSpan(
                text: terms,
                style: context.s12.medium.withColor(context.primary),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // TODO:Terms screen.
                  },
              ),
              TextSpan(
                text: agreement.substring(
                  termsStart + terms.length,
                  privacyStart,
                ),
              ),
              TextSpan(
                text: privacyPolicy,
                style: context.s12.medium.withColor(context.primary),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    // TODO:PriavcyPolicy
                  },
              ),

            ],
          ),
        ),
      ],
    );
  }
}