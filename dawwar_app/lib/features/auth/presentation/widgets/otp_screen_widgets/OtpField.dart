part of 'otp_form.dart';

class _OtpField extends StatelessWidget {
  final TextEditingController otpController;
  final VoidCallback onCompleted;
  final ValueChanged<String?> onChange;
  final String phoneNumber;

  const _OtpField({
    required this.otpController,
    required this.onCompleted,
    required this.onChange,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyOtpCubit, VerifyOtpState>(
      buildWhen: (previous, current) =>
          current is VerifyOtpError || current is VerifyOtpLoading,
      builder: (context, state) {
        return PinFields(
          otpController: otpController,
          onCompleted: (value) => onCompleted(),
          onChange: onChange,
          phoneNumber: phoneNumber,
          errorText: state is VerifyOtpError ? state.error : null,
        );
      },
    );
  }
}