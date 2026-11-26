part of 'login_form.dart';

class _JoinUsButton extends StatelessWidget {
  const new();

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