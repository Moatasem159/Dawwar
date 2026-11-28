import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/widgets/app_logo.dart';
import 'package:material_ui/material_ui.dart';

class PageTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const PageTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: Column(
        crossAxisAlignment: .start,
        spacing: AppSpacing.s22,
        children: [
          const SizedBox(height: 100),
          const SizedBox(width: 100, height: 50, child: AppLogo()),
          Column(
            spacing: AppSpacing.s8,
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: context.s24.bold.withColor(context.textColors.primary),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: context.s16.regular.withColor(
                    context.textColors.secondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}