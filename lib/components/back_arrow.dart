import 'package:flutter/material.dart';

class BackArrowAvatar extends StatelessWidget {
  final VoidCallback? onTap;

  const BackArrowAvatar({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: const CircleAvatar(
        radius: 20,
        backgroundColor: Colors.grey, // circle background color
        child: Icon(
          Icons.arrow_back_ios,
          color: Colors.white,
          size: 18,
        ),
      ),
    );
  }
}
