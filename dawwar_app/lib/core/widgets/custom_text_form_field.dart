import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String title;
  final String hint;
  final Widget? prefixIcon;
  final bool isPhoneField;
  final CountryCode? initialCountryCode;
  final TextInputType? keyboardType;
  final ValueChanged<CountryCode>? onCountryChanged;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmit;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final AutovalidateMode? autovalidateMode;
  final TextDirection? textDirection;
  final TextInputAction ?textInputAction;

  const CustomTextFormField({
    super.key,
    this.controller,
    required this.title,
    required this.hint,
    this.onChanged,
    this.prefixIcon,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.obscureText = false,
    this.autovalidateMode,
    this.textDirection,
    this.textInputAction, this.onSubmit,
  }) : onCountryChanged = null,
       // A phone field needs a country code: use .withCountryCode.
       isPhoneField = false,
       initialCountryCode = null;

  const CustomTextFormField.withCountryCode({
    super.key,
    this.controller,
    required this.title,
    required this.hint,
    this.prefixIcon,
    this.keyboardType,
    required this.onCountryChanged,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    required this.initialCountryCode,
    this.obscureText = false,
    this.autovalidateMode,
    this.textDirection,
    this.textInputAction, this.onSubmit,
  }) : isPhoneField = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 14,
      crossAxisAlignment: .start,
      children: [
        Text(
          title,
          style: context.s16.regular.withColor(context.textColors.primary),
        ),
        Row(
          spacing: 8,
          crossAxisAlignment: .start,
          textDirection: textDirection,
          children: [
            if (isPhoneField)
              Expanded(
                flex: 1,
                child: CountryCodePicker(
                  onChanged: onCountryChanged,
                  initialValue: initialCountryCode!,
                ),
              ),
            Expanded(
              flex: 3,
              child: TextFormField(
                textDirection: textDirection,
                obscureText: obscureText,
                autovalidateMode: autovalidateMode,
                controller: controller,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                validator: validator,
                onChanged: onChanged,
                textInputAction: textInputAction,
                onFieldSubmitted: onSubmit,
                onTapOutside: (event) =>
                    FocusManager.instance.primaryFocus?.unfocus(),
                decoration: InputDecoration(
                  hintText: hint,
                  hintTextDirection: textDirection,
                  constraints: const BoxConstraints(minHeight: 56),
                  prefixIcon: prefixIcon,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}