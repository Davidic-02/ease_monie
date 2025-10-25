import 'package:flutter/material.dart';

class CustomTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onNotification;

  const CustomTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.onNotification,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // 🔥 make it expand full width
     // padding: const EdgeInsets.symmetric(horizontal: 20), // keep nice margins
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          GestureDetector(
            onTap: onBack ?? () => Navigator.pop(context),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.black38, size: 22),
            ),
          ),

          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Notification button
          GestureDetector(
            onTap: onNotification,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.notifications,
                  color: Colors.black38, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}
