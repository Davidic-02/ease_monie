import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Loan extends HookWidget {
  const Loan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Loan'),
      ),
      body: Container(
        // Loan content
      ),
    );
  }
}