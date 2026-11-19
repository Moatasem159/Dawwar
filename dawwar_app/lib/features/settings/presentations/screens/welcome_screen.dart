import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/settings/presentations/widgets/welcome_widgets/screen_body.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScaffold(body: WelcomeScreenBody());
  }
}