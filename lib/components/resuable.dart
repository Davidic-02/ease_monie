import 'package:flutter/material.dart';



class ReusableButton extends StatelessWidget {
  final String text;            // button label
  final VoidCallback onPressed; // function when tapped
  final Color color;            // background color
  final Color textColor;
  const ReusableButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.blue,       // default
    this.textColor = Colors.white,  // default
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity, child:
        ElevatedButton(
        style: ElevatedButton.styleFrom(
        backgroundColor: color, // background
        padding: const EdgeInsets.symmetric(
        horizontal: 40,
        vertical: 15,
    ),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    ),
    ),
    onPressed: onPressed,
    child: Text(
    text,
    style: TextStyle(
    color: textColor,
    fontSize: 16,
    fontWeight: FontWeight.bold,
    ),


    ) ));

  }}