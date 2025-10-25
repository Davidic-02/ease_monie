import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Charity extends HookWidget {
  const Charity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Charity'),
      ),
      body: Container(
        // Charity content
      ),
    );
  }
}