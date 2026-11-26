import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/pin_fields.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/resend_button.dart';
import 'package:material_ui/material_ui.dart';

class OtpForm extends StatefulWidget {
  final OtpScreenParams params;

  const OtpForm({super.key, required this.params});

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  late final TextEditingController _otpController;
  late final GlobalKey<FormState> _formKey;
  late final ValueNotifier<bool> _isEnabled;

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    _isEnabled= ValueNotifier(false);
  }

  void _updateEnabled(String? otp) {
    _isEnabled.value = otp?.length == 6;
  }

  void _send() {
    if (_formKey.currentState!.validate()) {}
    // context.read<SignupOtpCubit>().verifyOtp(
    //   VerifyOtpRequest(
    //     otp: _otpController.text,
    //     countryCode: widget.params.countryCode,
    //     phoneNumber: widget.params.phoneNumber,
    //   ),
    // );
  }

  @override
  void dispose() {
    _otpController.dispose();
    _isEnabled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.s22),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: .spaceBetween,
            children: [
              Column(
                spacing: AppSpacing.s12,
                children: [
                  PinFields(
                    otpController: _otpController,
                    onChange: (otp) => _updateEnabled(otp),
                    validator: (value) {
                      //ADD Error Code State:context.l10n.wrongCodeTryAgain;
                      return null;
                    },
                    phoneNumber: widget.params.completePhoneNumber,
                  ),
                  ResendButton(params: widget.params, expireInSeconds: 120)
                ],
              ),
              Column(
                spacing: AppSpacing.s8,
                children: [
                  ValueListenableBuilder(
                    valueListenable: _isEnabled,
                    builder: (context, value, child) {
                      return CustomButton(
                        onTap: value ? _send : null,
                        title: context.l10n.send,
                      );
                    },
                  ),
                  const SizedBox.shrink(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}