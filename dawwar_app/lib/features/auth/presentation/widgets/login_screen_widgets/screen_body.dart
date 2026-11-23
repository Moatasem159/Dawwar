
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/login_form.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreenBody extends StatelessWidget {
  final LoginStatus loginStatus;

  const LoginScreenBody({super.key, required this.loginStatus});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        spacing: AppSpacing.s22,
        crossAxisAlignment: .start,
        children: [
          PageTitle(loginStatus: loginStatus),
          LoginForm(loginStatus: loginStatus),
        ],
      ),
    );
  }
}