import 'package:dawwar_app/core/extension/context_extension.dart';
import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/utils/input_validation.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:dawwar_app/core/widgets/custom_text_form_field.dart';
import 'package:dawwar_app/features/auth/domain/entity/create_user_request.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/create_user_cubit/create_user_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

part 'create_button.dart';

class CreateUserForm extends StatefulWidget {
  final RequestOtpRequest params;

  const CreateUserForm({super.key, required this.params});

  @override
  State<CreateUserForm> createState() => _CreateUserFormState();
}

class _CreateUserFormState extends State<CreateUserForm> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final ValueNotifier<bool> _isEnabled;
  late final ValueNotifier<AutovalidateMode> _autoValidateMode;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _isEnabled = ValueNotifier(false);
    _autoValidateMode = ValueNotifier(.disabled);
  }

  void _disableValidateMode() {
    _autoValidateMode.value = .disabled;
    _formKey.currentState!.clearError();
  }

  void _enableValidateMode() {
    _autoValidateMode.value = .always;
  }

  void _updateEnabled() {
    _isEnabled.value = _nameController.text.isNotEmpty;
    _disableValidateMode();
  }

  void _create() {
    if (_formKey.currentState!.validate()) {
      context.read<CreateUserCubit>().createUser(
        CreateUserRequest(
          countryCode: widget.params.countryCode,
          phoneNumber: widget.params.phoneNumber,
          name: _nameController.text.trim(),
          email: _emailController.text.isEmpty
              ? null
              : _emailController.text.trim(),
        ),
      );
      _disableValidateMode();
    } else {
      _enableValidateMode();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _autoValidateMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateUserCubit, CreateUserState>(
      listenWhen: (previous, current) =>
          current is CreateUserSuccess || current is CreateUserError,
      listener: (context, state) {
        if (state is CreateUserSuccess) {
          const HomeRouteData().go(context);
        }
        if (state is CreateUserError) {
          context.showSnackBar(message: state.message);
        }
      },
      child: Expanded(
        child: Padding(
          padding: const .symmetric(
            horizontal: AppSpacing.s22,
            vertical: AppSpacing.s12,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Column(
                  spacing: AppSpacing.s16,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: _autoValidateMode,
                      builder: (context, value, child) {
                        return CustomTextFormField(
                          title: context.l10n.name,
                          controller: _nameController,
                          hint: context.l10n.enterYourName,
                          textInputAction: .next,
                          keyboardType: .name,
                          onSubmit: (value) {},
                          autovalidateMode: value,
                          validator: InputValidator.validateName(
                            l10n: context.l10n,
                          ),
                          onChanged: (value) => _updateEnabled(),
                        );
                      },
                    ),
                    CustomTextFormField(
                      title: context.l10n.optionalEmail,
                      controller: _emailController,
                      hint: "example@gmail.com",
                      textInputAction: .next,
                      keyboardType: .emailAddress,
                      onSubmit: (value) {},
                      autovalidateMode: _autoValidateMode.value,
                      validator: InputValidator.validateEmail(
                        l10n: context.l10n,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r"[a-zA-Z0-9@._%+\-]"),
                        ),
                      ],
                      onChanged: (value) => _updateEnabled(),
                    ),
                  ],
                ),
                _CreateButton(isEnabled: _isEnabled, onTap: _create),
              ],
            ),
          ),
        ),
      ),
    );
  }
}