import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/widgets/custom_appbar.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/login_screen_widgets/screen_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
  final LoginStatus loginStatus;

  const LoginScreen({super.key, required this.loginStatus});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppbar(),
      body: BlocProvider<LoginCubit>(
        create: (context) => LoginCubit(GetIt.I.get<LoginUsecase>()),
        child: LoginScreenBody(loginStatus: loginStatus),
      ),
    );
  }
}