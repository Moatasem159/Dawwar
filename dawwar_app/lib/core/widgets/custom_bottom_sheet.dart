import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:material_ui/material_ui.dart';

class CustomBottomSheet extends StatelessWidget {
  const CustomBottomSheet({
    super.key,
    required this.body,
    this.onClose,
    this.flatBottom = true,
  });

  final Widget body;
  final VoidCallback? onClose;
  final bool flatBottom;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: body,
    );
  }
}