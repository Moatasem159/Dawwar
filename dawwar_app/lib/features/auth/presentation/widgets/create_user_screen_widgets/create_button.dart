part of 'create_user_form.dart';

class _CreateButton extends StatelessWidget {
  final ValueNotifier<bool> isEnabled;
  final VoidCallback onTap;

  const _CreateButton({required this.isEnabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateUserCubit, CreateUserState>(
      builder: (context, state) {
        return ValueListenableBuilder(
          valueListenable: isEnabled,
          builder: (context, value, child) {
            return CustomButton(
              onTap: state is CreateUserLoading
                  ? null
                  : value
                  ? onTap
                  : null,
              title: context.l10n.startNow,
              child: state is CreateUserLoading
                  ? const CircularProgressIndicator()
                  : null,
            );
          },
        );
      },
    );
  }
}