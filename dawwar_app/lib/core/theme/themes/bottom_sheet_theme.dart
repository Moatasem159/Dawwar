part of '../app_theme.dart';

class _BottomSheetTheme {
  const _BottomSheetTheme();

  static BottomSheetThemeData get light => const BottomSheetThemeData(
    elevation: 5,
    showDragHandle: true,
    dragHandleSize: Size(40,4),
    backgroundColor: LightColors.appBackground,
    dragHandleColor: DarkColors.strongBorder,
    shape: RoundedRectangleBorder(borderRadius: .all(.circular(24))),
  );

  static BottomSheetThemeData get dark => const BottomSheetThemeData(
    elevation: 5,
    showDragHandle: true,
    dragHandleSize: Size(40,4),
    dragHandleColor: DarkColors.strongBorder,
    backgroundColor: DarkColors.appBackground,
    shape: RoundedRectangleBorder(borderRadius: .all(.circular(24))),
  );
}