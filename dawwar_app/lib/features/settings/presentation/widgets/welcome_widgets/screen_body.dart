import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/widgets/custom_card.dart';
import 'package:dawwar_app/features/settings/presentation/widgets/welcome_widgets/description.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreenBody extends StatelessWidget {
  const WelcomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const .symmetric(horizontal: AppSpacing.s16),
        child: Column(
          children: [
            const Spacer(),
            const Description(),
            const Spacer(),
            Column(
              spacing: AppSpacing.s12,
              children: [
                CustomCard(title: context.l10n.joinAsGuest),
                CustomCard(
                  title: context.l10n.login,
                  onTap: () =>
                      const LoginRoute(LoginStatus.oldLogin).push(context),
                ),
                CustomCard(
                  title: context.l10n.joinUs,
                  onTap: () =>
                      const LoginRoute(LoginStatus.newLogin).push(context),
                ),
                const SizedBox.shrink(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}