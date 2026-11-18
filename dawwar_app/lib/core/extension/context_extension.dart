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