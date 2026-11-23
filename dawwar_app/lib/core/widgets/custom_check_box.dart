import 'package:material_ui/material_ui.dart';

class CustomCheckBox extends StatefulWidget {
  final void Function(bool? isChecked)? onCheck;
  const CustomCheckBox({super.key, this.onCheck});
  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}
class _CustomCheckBoxState extends State<CustomCheckBox> {
  late bool _isCheck;
  @override
  void initState() {
    super.initState();
    _isCheck = false;
  }
  void onCheck(bool? value) {
    _isCheck = value!;
    setState(() {});
    widget.onCheck!.call(_isCheck);
  }
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: _isCheck,

      onChanged: (value) {
        onCheck(value);
      },
    );
  }
}