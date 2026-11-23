import 'package:dawwar_app/core/widgets/custom_appbar.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/screen_body.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreen extends StatelessWidget {
  final OtpScreenParams params;

  const OtpScreen({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppbar(),
      body: OtpScreenBody(params: params),
    );
  }
}