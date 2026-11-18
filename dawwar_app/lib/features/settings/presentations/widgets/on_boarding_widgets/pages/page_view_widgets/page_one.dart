part of 'page_view_builder.dart';
class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: Column(
        mainAxisSize: .min,
        spacing: AppSpacing.s46,
        children: [
          PageImage(
            image: Assets.images.onBoarding.rectangle1.provider(),
            child: Positioned(
              left: AppSpacing.s16,
              bottom: AppSpacing.s16,
              child: ImageHint(
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(AppIcons.star, color: context.primary, size: 14),
                    Column(
                      crossAxisAlignment: .start,
                      spacing: 1,
                      children: [
                        Text(
                          'مرسيدس GLC 300',
                          style: context.s12.bold.withColor(Colors.white),
                        ),
                        Text(
                          '5,190,000 جنيه',
                          style: context.s10.medium.withColor(context.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          PageDescription(
            title: context.l10n.easySearch,
            subTitle: context.l10n.easySearchDescription,
          ),
        ],
      ),
    );
  }
}