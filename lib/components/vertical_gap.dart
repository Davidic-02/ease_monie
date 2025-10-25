import 'package:flutter/material.dart';

/// Creates vertical space based on screen height.
/// Example: verticalGap(context, 0.05) -> 5% of screen height
Widget verticalGap(BuildContext context, double fraction) {
  final screenHeight = MediaQuery.of(context).size.height;
  return SizedBox(height: screenHeight * fraction);
}


double horizontalGap1(BuildContext context, double fraction) {
  final screenWidth = MediaQuery.of(context).size.width;
  return screenWidth * fraction; // return just the number
}
