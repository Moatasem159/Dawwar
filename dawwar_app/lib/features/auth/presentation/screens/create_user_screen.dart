import 'package:dawwar_app/core/widgets/custom_appbar.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/domain/usecases/create_user_usecase.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/create_user_cubit/create_user_cubit.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/create_user_screen_widgets/screen_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class CreateUserScreen extends StatelessWidget {
  final RequestOtpRequest params;

  const CreateUserScreen({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppbar(),
      body: BlocProvider<CreateUserCubit>(
        create: (context) => CreateUserCubit(GetIt.I.get<CreateUserUsecase>()),
        child: CreateUserScreenBody(params: params),
      ),
    );
  }
}