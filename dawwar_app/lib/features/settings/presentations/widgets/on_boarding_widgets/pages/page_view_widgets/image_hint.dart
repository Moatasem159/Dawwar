part of 'page_view_builder.dart';

class ImageHint extends StatelessWidget {
  final Widget child;
  final BoxConstraints? constraints;

  const ImageHint({super.key, required this.child, this.constraints});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(
        horizontal: AppSpacing.s12,
        vertical: AppSpacing.s8,
      ),
      constraints: constraints,
      decoration: ShapeDecoration(
        color: const Color(0xC6121212),
        shape: RoundedSuperellipseBorder(
          borderRadius: .circular(AppRadius.r12),
          side: const BorderSide(color: Color(0xff3A3A3A)),
        ),
      ),
      child: child,
    );
  }
}