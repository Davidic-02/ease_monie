import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Insurance extends HookWidget {
  const Insurance({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Insurance'),
      ),
      body: Container(
        // Insurance content
      ),
    );
  }
}