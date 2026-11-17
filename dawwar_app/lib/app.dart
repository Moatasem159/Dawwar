import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class Dawwar extends StatelessWidget {
  final AppTheme theme;

  const Dawwar({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale("ar"),
      themeMode: .dark,
      darkTheme: theme.darkTheme,
      scrollBehavior: const ScrollBehavior().copyWith(overscroll: false),
      home: Scaffold(),
    );
  }
}