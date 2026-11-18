import 'package:dawwar_app/core/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class CustomScaffold extends StatelessWidget {
  final Widget? body;

  const CustomScaffold({super.key, this.body});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.systemOverlayStyle(context),
      child: Scaffold(body: body),
    );
  }
}