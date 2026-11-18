import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:dawwar_app/features/splash/presentation/widgets/screen_body.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomScaffold(body: SplashScreenBody());
  }
}