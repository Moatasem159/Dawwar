import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/utils/app_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

class PinFields extends StatelessWidget {
  final String phoneNumber;
  final TextEditingController _otpController;
  final FormFieldValidator<String>? validator;
  final void Function(String? otp)? onChange;
  final ValueChanged<String>? onCompleted;
  final String? errorText;

  const PinFields({
    super.key,
    required this._otpController,
    required this.phoneNumber,
    this.validator,
    this.onChange,
    this.onCompleted,
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: AppSpacing.s22,
      children: [
        Text(
          context.l10n.enterTheOtpSent(phoneNumber),
          style: context.s16.regular,
        ),
        Directionality(
          textDirection: .ltr,
          child: Pinput(
            length: 6,
            mainAxisAlignment: .spaceAround,
            onTapOutside: (event) =>
                FocusManager.instance.primaryFocus?.unfocus(),
            controller: _otpController,
            validator: validator,
            keyboardType: .number,
            defaultPinTheme: PinTheme(
              width: 56,
              height: 56,
              constraints: const BoxConstraints(minWidth: 56, maxWidth: 56),
              textStyle: context.s20.regular,
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceContainer,
                border: Border.all(color: context.borderColors.normal),
                borderRadius: .circular(AppSpacing.s12),
              ),
            ),
            focusedPinTheme: PinTheme(
              width: 56,
              height: 56,
              constraints: const BoxConstraints(minWidth: 56, maxWidth: 56),
              textStyle: context.s20.regular,
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: .circular(AppSpacing.s16),
                border: Border.all(
                  width: 1.5,
                  color: context.borderColors.normal,
                ),
              ),
            ),
            errorBuilder: (errorText, pin) {
              return Padding(
                padding: const .only(top: 8),
                child: Row(
                  spacing: 8,
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      errorText!,
                      style: context.s12.medium.withColor(
                        context.textColors.error,
                      ),
                    ),
                    Icon(AppIcons.alert, color: context.colorScheme.error),
                  ],
                ),
              );
            },
            onChanged: onChange,
            onCompleted: onCompleted,
            errorText: errorText,
            forceErrorState: errorText != null,
            showErrorWhenFocused: false,
          ),
        ),
      ],
    );
  }
}