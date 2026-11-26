import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/widgets/custom_appbar.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/screen_body.dart';


class LoginScreen extends StatelessWidget {
  final LoginStatus loginStatus;

  const LoginScreen({super.key, required this.loginStatus});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppbar(),
      body: LoginScreenBody(loginStatus: loginStatus),
    );
  }
}