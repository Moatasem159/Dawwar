import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/widgets/app_logo.dart';
import 'package:material_ui/material_ui.dart';

class PageTitle extends StatelessWidget {
  final LoginStatus loginStatus;

  const PageTitle({super.key, required this.loginStatus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.s22,
        children: [
          const SizedBox(
            height: 100,
          ),
          const Hero(
            tag: "AppLogo",
            child: SizedBox(width: 100, height: 50, child: AppLogo()),
          ),
          Text(switch (loginStatus) {
            LoginStatus.oldLogin => context.l10n.login,
            LoginStatus.newLogin => context.l10n.createAccount,
          }, style: context.s24.bold.withColor(context.textColors.primary)),
        ],
      ),
    );
  }
}