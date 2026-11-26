import 'package:dawwar_app/core/widgets/custom_appbar.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:dawwar_app/features/auth/presentation/cubits/verify_otp_cubit/verify_otp_cubit.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/screen_body.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreen extends StatelessWidget {
  final OtpScreenParams params;

  const OtpScreen({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppbar(),
      body: BlocProvider<VerifyOtpCubit>(
        create: (context) =>
            VerifyOtpCubit(GetIt.I.get<VerifyOtpUsecase>()),
        child: OtpScreenBody(params: params),
      ),
    );
  }
}