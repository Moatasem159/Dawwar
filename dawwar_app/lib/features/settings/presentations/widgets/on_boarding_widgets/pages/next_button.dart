import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/route/app_router.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/widgets/custom_button.dart';
import 'package:material_ui/material_ui.dart';

class NextButton extends StatelessWidget {
  const NextButton({
    super.key,
    required this._currentPage,
    required this._pageController,
  });

  final ValueNotifier<double> _currentPage;
  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _currentPage,
      builder: (context, value, child) {
        return Padding(
          padding: const .symmetric(horizontal: AppSpacing.s22),
          child: SizedBox(
            width: .infinity,
            child: CustomButton(
              onTap: () {
                if (_currentPage.value < 2) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.fastEaseInToSlowEaseOut,
                  );
                } else {
                  WelcomeRoute().go(context);
                }
              },
              title: _currentPage.value == 2
                  ? context.l10n.startNow
                  : context.l10n.next,
            ),
          ),
        );
      },
    );
  }
}