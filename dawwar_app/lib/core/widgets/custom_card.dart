import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:material_ui/material_ui.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const CustomCard({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: .infinity,
        child: Card(
          child: Center(
            child: Padding(
              padding: const .symmetric(vertical: AppSpacing.s16),
              child: Text(
                title,
                style: context.s12.medium.withColor(context.textColors.primary),
              ),
            ),
          ),
        ),
      ),
    );
  }
}