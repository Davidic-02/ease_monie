import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CheckboxExample extends HookWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;


  const CheckboxExample({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return
        Checkbox(
          value: value,
          activeColor: Colors.blue, // color when checked
          checkColor: Colors.white, // tick mark color
          onChanged: onChanged
        );}
}
