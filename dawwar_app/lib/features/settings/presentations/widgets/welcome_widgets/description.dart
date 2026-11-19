import 'package:material_ui/material_ui.dart';
import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/features/settings/presentations/widgets/welcome_widgets/app_logo.dart';

class Description extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s30,
      children: [
        const Padding(
          padding: .symmetric(horizontal: AppSpacing.s30),
          child: AppLogo(),
        ),
        Column(
          spacing: AppSpacing.s8,
          children: [
            Text(
              context.l10n.easySearch,
              style: context.s24.bold.withColor(context.textColors.primary),
            ),
            Text(
              context.l10n.welcomeText,
              style: context.s16.regular.withColor(
                context.textColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}