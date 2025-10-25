import 'package:flutter/material.dart';

class ReusableTextfield extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final double? width;

  const ReusableTextfield({
    super.key,
    this.hint = "Cardholder",
    this.controller,
    this.keyboardType = TextInputType.text,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return
      SizedBox(
        width: width, child:
      TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      decoration: InputDecoration(

        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[600]),
        filled: true,
        fillColor: Colors.grey[200], // light grey background
        border: OutlineInputBorder(
          borderSide: BorderSide.none, // no visible border
          borderRadius: BorderRadius.circular(8), // rounded corners like Material default
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
      ),
    ));
  }
}
