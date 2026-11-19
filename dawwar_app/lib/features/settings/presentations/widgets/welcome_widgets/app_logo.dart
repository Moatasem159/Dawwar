import 'package:dawwar_app/core/gen/assets.gen.dart';
import 'package:dawwar_app/core/theme/themes_extension.dart';
import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image(
      image: context.isDark
          ? Assets.images.logo.darkLogo.provider()
          : Assets.images.logo.lightLogo.provider(),
    );
  }
}