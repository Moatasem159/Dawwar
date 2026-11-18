part of 'page_view_builder.dart';

class PageDescription extends StatelessWidget {
  final String title;
  final String subTitle;

  const PageDescription({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.s12,
      crossAxisAlignment: .start,
      children: [
        Text(
          title,
          style: context.s24.bold.withColor(context.textColors.primary),
        ),
        Text(
          subTitle,
          style: context.s12.regular.withColor(context.textColors.secondary),
        ),
      ],
    );
  }
}