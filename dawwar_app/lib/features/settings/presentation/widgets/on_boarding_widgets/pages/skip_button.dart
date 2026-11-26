import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:material_ui/material_ui.dart';

class SkipButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => WelcomeRoute().go(context),
      child: Container(
        padding: const .symmetric(
          horizontal: AppSpacing.s12,
          vertical: AppSpacing.s8,
        ),
        decoration: ShapeDecoration(
          color: context.colorScheme.surfaceContainer,
          shape: RoundedSuperellipseBorder(
            borderRadius: .circular(AppSpacing.s12),
          ),
        ),
        child: Text(
          context.l10n.skip,
          style: context.s12.medium.withColor(context.textColors.secondary),
        ),
      ),
    );
  }
}