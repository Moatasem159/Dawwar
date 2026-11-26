import 'package:dawwar_app/core/widgets/custom_snack_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

extension SizeExtension on BuildContext {
  double get screenHeight => MediaQuery.sizeOf(this).height;

  double get screenWidth => MediaQuery.sizeOf(this).width;

  EdgeInsets get screenPadding => MediaQuery.paddingOf(this);
}

extension GoRouterExtension on BuildContext {
  String get currentRoute => GoRouter.of(this).state.name ?? '';
}



extension FunctionsExtension on BuildContext {
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar({
    required String message,
    SnackBarType type = .normal,
    Duration duration = const Duration(milliseconds: 4000),
  }) => ScaffoldMessenger.of(this).showSnackBar(
    snackBar(message: message, type: type, duration: duration, context: this),
  );

  void hideSnackBar() => ScaffoldMessenger.of(this).hideCurrentSnackBar();

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
  showSnackBarWithIcon({
    required String message,
    SnackBarType type = .normal,
    Duration duration = const Duration(milliseconds: 4000),
    required IconData icon,
  }) => ScaffoldMessenger.of(this).showSnackBar(
    snackBarWithIcon(
      message: message,
      type: type,
      duration: duration,
      icon: icon,
      context: this,
    ),
  );
}