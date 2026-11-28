import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/features/auth/domain/entity/otp_screen_params.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/otp_screen_widgets/otp_form.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreenBody extends StatelessWidget {
  final OtpScreenParams params;

  const OtpScreenBody({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        spacing: AppSpacing.s12,
        crossAxisAlignment: .start,
        children: [
          PageTitle(title: context.l10n.checkPhoneNumber),
          OtpForm(params: params),
        ],
      ),
    );
  }
}