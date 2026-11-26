import 'package:dawwar_app/core/extension/context_extension.dart';
import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/utils/input_validation.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:dawwar_app/core/widgets/custom_check_box.dart';
import 'package:dawwar_app/core/widgets/custom_text_form_field.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/country_code_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'join_us_button.dart';

part 'phone_field.dart';

part 'login_button.dart';

part 'terms_and_privacy_button.dart';

class LoginForm extends StatefulWidget {
  final LoginStatus loginStatus;

  const LoginForm({super.key, required this.loginStatus});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _phoneNumberController;
  late CountryCode _countryCode;
  late final ValueNotifier<bool> _isEnabled;
  late final ValueNotifier<AutovalidateMode> _autoValidateMode;
  bool? _acceptedTerms;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _phoneNumberController = TextEditingController();
    _countryCode = kCountryCodes.first;
    _isEnabled = ValueNotifier(false);
    _autoValidateMode = ValueNotifier(.disabled);
    if (widget.loginStatus == .newLogin) {
      _acceptedTerms = false;
    }
  }

  void _disableValidateMode() {
    _autoValidateMode.value = .disabled;
    _formKey.currentState!.clearError();
  }

  void _enableValidateMode() {
    _autoValidateMode.value = .always;
  }

  void _updateEnabled() {
    if (widget.loginStatus == .newLogin) {
      _isEnabled.value =
          (_phoneNumberController.text.length > 4 && _acceptedTerms!);
    } else {
      _disableValidateMode();
      _isEnabled.value = _phoneNumberController.text.length > 4;
    }
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      context.read<LoginCubit>().login(
        RequestOtpRequest(
          countryCode: _countryCode.iso,
          phoneNumber: _phoneNumberController.text,
        ),
      );
      _disableValidateMode();
    } else {
      _enableValidateMode();
    }
  }

  @override
  void dispose() {
    _phoneNumberController.dispose();
    _isEnabled.dispose();
    _autoValidateMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current is RequestOtpSuccess || current is RequestOtpError,
      listener: (context, state) {
        if (state is RequestOtpSuccess && !state.isResend) {
          OtpRoute(
            OtpScreenParams(
              countryCode: _countryCode.iso,
              dialCode: _countryCode.code,
              phoneNumber: _phoneNumberController.text,
              expiresInSeconds: state.data.expiresInSeconds,
            ),
          ).push(context);
        }
        if (state is RequestOtpError) {
          context.showSnackBar(message: state.message);
        }
      },
      child: Expanded(
        child: Padding(
          padding: const .symmetric(horizontal: AppSpacing.s22),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                PhoneField(
                  autoValidateMode: _autoValidateMode,
                  countryCode: _countryCode,
                  onCountryChange: (value) => _countryCode = value,
                  onTap: _login,
                  phoneNumberController: _phoneNumberController,
                  acceptedTerms: _acceptedTerms,
                  onChanged: (value) => _updateEnabled(),
                ),
                Column(
                  spacing: AppSpacing.s12,
                  children: [
                    if (widget.loginStatus == .newLogin)
                      _TermsAndPrivacyButton(
                        onCheck: (isChecked) {
                          _acceptedTerms = isChecked;
                          _updateEnabled();
                        },
                      ),
                    _LoginButton(
                      onTap: _login,
                      isEnabled: _isEnabled,
                      loginStatus: widget.loginStatus,
                    ),
                    if (widget.loginStatus == .oldLogin) const _JoinUsButton(),
                    const SizedBox.shrink(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}