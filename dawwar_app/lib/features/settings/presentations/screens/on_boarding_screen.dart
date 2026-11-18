import 'package:material_ui/material_ui.dart';
import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/settings/presentations/widgets/on_boarding_widgets/screen_body.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScaffold(body: OnBoardingScreenBody());
  }
}