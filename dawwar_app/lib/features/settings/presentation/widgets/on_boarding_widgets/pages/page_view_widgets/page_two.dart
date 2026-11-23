part of 'page_view_builder.dart';

class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: Column(
        mainAxisSize: .min,
        spacing: AppSpacing.s46,
        children: [
          PageImage(
            addOverlay: false,
            image: Assets.images.onBoarding.rectangle2.provider(),
          ),
          PageDescription(
            title: context.l10n.compareAndDecide,
            subTitle: context.l10n.compareAndDecideDescription,
          ),
        ],
      ),
    );
  }
}