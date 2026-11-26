import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/features/settings/presentation/widgets/language_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dawwar_app/features/settings/presentation/widgets/on_boarding_widgets/pages/next_button.dart';
import 'package:dawwar_app/features/settings/presentation/widgets/on_boarding_widgets/pages/skip_button.dart';
import 'package:dawwar_app/features/settings/presentation/widgets/on_boarding_widgets/pages/page_view_widgets/page_view_builder.dart';

class OnBoardingScreenBody extends StatefulWidget {
  const OnBoardingScreenBody({super.key});

  @override
  State<OnBoardingScreenBody> createState() => _OnBoardingScreenBodyState();
}

class _OnBoardingScreenBodyState extends State<OnBoardingScreenBody> {
  late final int _totalPages;
  late ValueNotifier<double> _currentPage;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _totalPages = 3;
    _currentPage = ValueNotifier(0.0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _currentPage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Column(
              spacing: AppSpacing.s4,
              crossAxisAlignment: .end,
              children: [
                const Padding(
                  padding:  .symmetric(
                    horizontal: AppSpacing.s22,
                    vertical: AppSpacing.s12,
                  ),
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [LanguageButton(), SkipButton()],
                  ),
                ),
                PageViewBuilder(
                  pageController: _pageController,
                  currentPage: _currentPage,
                  totalPages: _totalPages,
                ),
              ],
            ),
          ),
          Padding(
            padding: const .symmetric(horizontal: AppSpacing.s22),
            child: NextButton(
              currentPage: _currentPage,
              pageController: _pageController,
            ),
          ),
        ],
      ),
    );
  }
}