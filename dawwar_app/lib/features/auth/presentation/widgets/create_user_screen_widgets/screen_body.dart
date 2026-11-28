import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/features/auth/domain/entity/request_otp_request.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/create_user_screen_widgets/create_user_form.dart';
import 'package:dawwar_app/features/auth/presentation/widgets/page_title.dart';
import 'package:material_ui/material_ui.dart';

class CreateUserScreenBody extends StatelessWidget {
  final RequestOtpRequest params;

  const CreateUserScreenBody({super.key, required this.params});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              spacing: AppSpacing.s12,
              crossAxisAlignment: .start,
              children: [
                PageTitle(
                  title: context.l10n.completeYourData,
                  subtitle: context.l10n.completeYourDataSubtitle,
                ),
                CreateUserForm(params: params),
              ],
            ),
          )
        ],
      ),
    );
  }
}