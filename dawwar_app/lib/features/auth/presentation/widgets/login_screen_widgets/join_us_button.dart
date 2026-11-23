import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

class JoinUsButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: context.s12.medium.withColor(context.textColors.primary),
        children: [
          TextSpan(text: context.l10n.doNotHaveAccount),
          TextSpan(
            text: " ${context.l10n.joinUs}",
            style: context.s12.medium.withColor(context.primary),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                const LoginRoute(LoginStatus.newLogin).push(context);
              },
          ),
        ],
      ),
    );
  }
}