part of 'login_form.dart';

class _LoginButton extends StatelessWidget {
  final LoginStatus loginStatus;
  final ValueNotifier<bool> isEnabled;
  final VoidCallback onTap;

  const new({
    required this.onTap,
    required this.isEnabled,
    required this.loginStatus,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        return ValueListenableBuilder(
          valueListenable: isEnabled,
          builder: (context, value, child) => CustomButton(
            onTap: state is RequestOtpLoading
                ? null
                : value
                ? onTap
                : null,
            title: switch (loginStatus) {
              .oldLogin => context.l10n.login,
              .newLogin => context.l10n.createAccount,
            },
            child: state is RequestOtpLoading
                ? const CircularProgressIndicator()
                : null,
          ),
        );
      },
    );
  }
}