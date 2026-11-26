part of 'page_view_builder.dart';
class PageThree extends StatelessWidget {
  const PageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: AppSpacing.s22),
      child: Column(
        mainAxisSize: .min,
        spacing: AppSpacing.s46,
        children: [
          PageImage(
            image: Assets.images.onBoarding.rectangle3.provider(),
            child: Positioned(
              right: AppSpacing.s16,
              bottom: AppSpacing.s16,
              child: Column(
                spacing: AppSpacing.s8,
                children: [
                  ImageHint(
                    constraints: const BoxConstraints(maxWidth: 160),
                    child: Row(
                      spacing: 8,
                      children: [
                        Icon(AppIcons.shield, color: context.primary),
                        Expanded(
                          child: Text(
                            context.l10n.fullCheckUp,
                            style: context.s10.bold.withColor(Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ImageHint(
                    constraints: const BoxConstraints(maxWidth: 160),
                    child: Row(
                      spacing: 8,
                      children: [
                        Icon(AppIcons.gem, color: context.primary),
                        Expanded(
                          child: Text(
                            context.l10n.pointsWithBooking,
                            style: context.s10.bold.withColor(Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          PageDescription(
            title: context.l10n.maintainAndChecks,
            subTitle: context.l10n.maintainAndChecksDescription,
          ),
        ],
      ),
    );
  }
}