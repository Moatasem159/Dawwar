import 'package:dawwar_app/core/gen/assets.gen.dart';
import 'package:dawwar_app/core/l10n/localizations_extension.dart';
import 'package:dawwar_app/core/theme/sizes/radius.dart';
import 'package:dawwar_app/core/theme/sizes/spacing.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:dawwar_app/core/utils/app_icons.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:material_ui/material_ui.dart';

part 'page_one.dart';

part 'page_two.dart';

part 'page_three.dart';

part 'page_image.dart';

part 'image_hint.dart';

part 'page_description.dart';

part 'page_view_slider.dart';

class PageViewBuilder extends StatelessWidget {
  const PageViewBuilder({
    super.key,
    required this._pageController,
    required this._currentPage,
    required this._totalPages,
  });

  final PageController _pageController;
  final ValueNotifier<double> _currentPage;
  final int _totalPages;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: (value) {
              _currentPage.value = value.toDouble();
            },
            children: [const PageOne(), const PageTwo(), const PageThree()],
          ),
          PageViewSlider(totalPages: _totalPages, currentPage: _currentPage),
        ],
      ),
    );
  }
}