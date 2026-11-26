import 'package:dawwar_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class AuthShellRoute extends StatelessWidget {
  const AuthShellRoute({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (context) => LoginCubit(GetIt.I.get<LoginUsecase>()),
      child: child,
    );
  }
}