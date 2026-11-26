

import 'package:material_ui/material_ui.dart';

enum SnackBarType { normal, success, error }

SnackBar snackBar({
  required String message,
  SnackBarType type = .normal,
  required Duration duration,
  required BuildContext context,
}) {
  return SnackBar(
    duration: duration,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    content: Text(message),
  );
}

SnackBar snackBarWithIcon({
  required String message,
  required IconData icon,
  required SnackBarType type,
  required Duration duration,
  required BuildContext context,
}) {
  return SnackBar(
    duration: duration,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    content: Row(
      spacing: 12,
      children: [
        Icon(icon),
        Expanded(child: Text(message)),
      ],
    ),
  );
}