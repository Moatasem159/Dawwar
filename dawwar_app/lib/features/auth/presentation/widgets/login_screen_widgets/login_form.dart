import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/utils/input_validation.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:dawwar_app/core/widgets/custom_text_form_field.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/country_code_picker.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/join_us_button.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/terms_and_privacy_button.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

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
  late AutovalidateMode _autoValidateMode;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _phoneNumberController = TextEditingController();
    _countryCode = kCountryCodes.first;
    _autoValidateMode = AutovalidateMode.disabled;
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      // context.read<LoginCubit>().login(
      //   LoginRequest(
      //     countryCode: _countryCode.iso,
      //     phoneNumber: _phoneNumberController.text,
      //     password: _passwordController.text,
      //   ),
      // );
    } else {
      setState(() => _autoValidateMode = AutovalidateMode.always);
    }
  }

  @override
  void dispose() {
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.s22),
        child: Form(
          child: Column(
            mainAxisAlignment: .spaceBetween,
            children: [
              CustomTextFormField.withCountryCode(
                title: context.l10n.enterPhoneNumber,
                controller: _phoneNumberController,
                hint: context.l10n.phoneNumber,
                keyboardType: .phone,
                textDirection: .ltr,
                autovalidateMode: _autoValidateMode,
                validator: InputValidator.phoneValidator(context.l10n),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                initialCountryCode: _countryCode,
                onChanged: (value) => _countryCode = value,
              ),
              Column(
                spacing: AppSpacing.s12,
                children: [
                  if (widget.loginStatus == LoginStatus.newLogin)
                    TermsAndPrivacyButton(onCheck: (isChecked) {}),
                  CustomButton(
                    onTap: () => OtpRoute(
                      OtpScreenParams(
                        dialCode: _countryCode.code,
                        phoneNumber: _phoneNumberController.text,
                      ),
                    ).push(context),
                    title: switch (widget.loginStatus) {
                      LoginStatus.oldLogin => context.l10n.login,
                      LoginStatus.newLogin => context.l10n.createAccount,
                    },
                  ),
                  if (widget.loginStatus == LoginStatus.oldLogin)
                    const JoinUsButton(),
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