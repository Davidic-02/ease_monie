import 'package:flutter/material.dart';

// 🔹 Standard input fill color
const Color inputFill = Color(0xFFF5F5F5);

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;  // NEW - Optional icon at the start
  final String? hint;  // NEW - Optional hint text
  final int? maxLines;  // NEW - Optional for multiline text
  final ValueChanged<String>? onChanged;  // FIXED - Added proper type

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.keyboardType,
    this.prefixIcon,  // Optional
    this.hint,  // Optional
    this.maxLines = 1,  // Default to single line
    this.onChanged,  // FIXED - Added to constructor
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      onChanged: onChanged,  // FIXED - Added to TextField
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,  // NEW - Shows hint if provided
        prefixIcon: prefixIcon,  // NEW - Shows icon if provided
        filled: true,
        fillColor: inputFill,
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}