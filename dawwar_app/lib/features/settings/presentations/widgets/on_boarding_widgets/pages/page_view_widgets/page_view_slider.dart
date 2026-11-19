part of 'page_view_builder.dart';

class PageViewSlider extends StatelessWidget {
  final ValueNotifier<double> currentPage;
  final int totalPages;

  const PageViewSlider({
    super.key,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: ValueListenableBuilder<double>(
        valueListenable: currentPage,
        builder: (context, value, child) {
          final dotSize = const Size(20.0, 6);
          return DotsIndicator(
            position: value,
            dotsCount: totalPages,
            animate: true,
            decorator: DotsDecorator(
              spacing: const .symmetric(horizontal: AppSpacing.s4),
              size: const Size(6, 6),
              color: context.borderColors.normal,
              activeColor: context.primary,
              activeSize: dotSize,
              shape: RoundedRectangleBorder(
                borderRadius: .circular(AppRadius.r8),
              ),
              activeShape: RoundedRectangleBorder(
                borderRadius: .circular(AppRadius.r8),
              ),
            ),
          );
        },
      ),
    );
  }
}