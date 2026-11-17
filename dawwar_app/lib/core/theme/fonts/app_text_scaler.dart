import 'package:material_ui/material_ui.dart';

final class AppTextScaler {
  const AppTextScaler._();

  static TextScaler compute(BuildContext context) {
    final double shortestSide = MediaQuery.sizeOf(context).shortestSide;
    final double systemScale = MediaQuery.textScalerOf(context).scale(1.0);

    // Smoothly map 320dp -> 0.95 up to 900dp -> 1.3, no hard steps.
    final double t = ((shortestSide - 320) / (900 - 320)).clamp(0.0, 1.0);
    final double factor = 0.95 + t * (1.3 - 0.95);

    return TextScaler.linear((systemScale * factor).clamp(0.8, 3.0));
  }
}