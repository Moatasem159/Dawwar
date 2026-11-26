part of 'login_form.dart';
class PhoneField extends StatelessWidget {
  final ValueNotifier<AutovalidateMode> autoValidateMode;
  final TextEditingController phoneNumberController;
  final CountryCode countryCode;
  final bool? acceptedTerms;
  final VoidCallback onTap;
  final ValueChanged<CountryCode> onCountryChange;
  final ValueChanged<String>? onChanged;

  const PhoneField({
    super.key,
    required this.autoValidateMode,
    required this.phoneNumberController,
    required this.countryCode,
    this.acceptedTerms,
    required this.onTap,
    required this.onCountryChange,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: autoValidateMode,
      builder: (context, value, _) {
        return CustomTextFormField.withCountryCode(
          initialCountryCode: countryCode,
          title: context.l10n.enterPhoneNumber,
          controller: phoneNumberController,
          hint: context.l10n.phoneNumber,
          textInputAction: .done,
          keyboardType: .phone,
          textDirection: .ltr,
          onSubmit: (value) {
            if (value.length > 4 && (acceptedTerms ?? true)) {
              onTap();
            }
          },
          autovalidateMode: value,
          validator: InputValidator.phoneValidator(
            l10n: context.l10n,
            defaultCountry: () => countryCode.iso,
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onCountryChanged: onCountryChange,
          onChanged: onChanged,
        );
      },
    );
  }
}