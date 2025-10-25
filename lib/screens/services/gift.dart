import 'package:ease_monie/components/custom_topbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Gift extends HookWidget {
  const Gift({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: SingleChildScrollView(
      child: Column(
        children: [
          CustomTopBar(title: 'Gift'),
          SizedBox(height: 20,),
      Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
        child: Column(children: [
          Image.asset('assets/gift1.png',
          height: 100,
            width: double.infinity,
          )],

          ),
      ),
    ]),

      ));

  }
}