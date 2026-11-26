part of 'otp_form.dart';

class _SendButton extends StatelessWidget {
  final ValueNotifier<bool> isEnabled;
  final VoidCallback onTap;

  const _SendButton({required this.isEnabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyOtpCubit,VerifyOtpState>(
      builder: (context, state) {
        return ValueListenableBuilder(
          valueListenable: isEnabled,
          builder: (context, value, child) {
            return CustomButton(
              onTap: state is VerifyOtpLoading
                  ? null
                  : value
                  ? onTap
                  : null,
              title: context.l10n.send,
              child: state is VerifyOtpLoading
                  ? const CircularProgressIndicator()
                  : null,
            );
          },
        );
      },
    );
  }
}