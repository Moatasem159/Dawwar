import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/verify_otp_request.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/verify_otp_cubit/verify_otp_cubit.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/pin_fields.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/resend_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'OtpField.dart';

part 'send_button.dart';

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
    _isEnabled = ValueNotifier(false);
  }

  void _updateEnabled(String? otp) {
    _isEnabled.value = otp?.length == 6;
  }

  void _send() {
    if (_formKey.currentState!.validate()) {
      context.read<VerifyOtpCubit>().verifyOtp(
        VerifyOtpRequest(
          otp: _otpController.text,
          countryCode: widget.params.countryCode,
          phoneNumber: widget.params.phoneNumber,
        ),
      );
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    _isEnabled.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyOtpCubit, VerifyOtpState>(
      listenWhen: (previous, current) => current is VerifyOtpSuccess,
      listener: (context, state) {
        if (state is VerifyOtpSuccess && state.data.isNew) {
          CreateUserRoute(
            RequestOtpRequest(
              countryCode: widget.params.countryCode,
              phoneNumber: widget.params.phoneNumber,
            ),
          ).go(context);
        }
         else if (state is VerifyOtpSuccess) {
          const HomeRouteData().go(context);
        }
      },
      child: Expanded(
        child: Padding(
          padding: const .symmetric(horizontal: AppSpacing.s22,vertical: AppSpacing.s12),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: AppSpacing.s8,
              children: [
                Column(
                  spacing: AppSpacing.s12,
                  children: [
                    _OtpField(
                      otpController: _otpController,
                      onCompleted: _send,
                      onChange: (otp) => _updateEnabled(otp),
                      phoneNumber: widget.params.completePhoneNumber,
                    ),
                    ResendButtonBuilder(params: widget.params),
                  ],
                ),
                const Spacer(),
                _SendButton(isEnabled: _isEnabled, onTap: _send),
              ],
            ),
          ),
        ),
      ),
    );
  }
}