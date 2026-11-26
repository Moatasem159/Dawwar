import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Widget? child;
  final double width;
  final VoidCallback? onTap;

  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    this.width = .infinity,
     this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(onPressed: onTap, child: child ?? Text(title)),
    );
  }
}