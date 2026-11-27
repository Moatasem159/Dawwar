import 'package:dawwar_app/core/widgets/custom_scaffold.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeShellScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const HomeShellScreen({super.key, required this.navigationShell});

  @override
  State<HomeShellScreen> createState() => _HomeShellScreenState();
}

class _HomeShellScreenState extends State<HomeShellScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Profile errors are shown here once; the tabs that read the profile
    // stay mounted together and would each show the same SnackBar.
    return CustomScaffold(body: widget.navigationShell);
  }
}