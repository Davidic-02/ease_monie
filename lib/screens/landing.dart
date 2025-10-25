import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/screens/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/data/repos/user_repo.dart';

class Landing extends HookWidget {
  final UserRepository userRepository;
  const Landing({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(
      duration: const Duration(seconds: 2),)
      ..repeat(
          reverse: true
      );
    final scale = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    useEffect((){
      Future.delayed(const Duration(seconds:4),(){
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (_) =>  Onboarding(userRepository: userRepository) // ✅ PASS IT HERE
            )
        );
      });
      });


    return
      Scaffold( backgroundColor: myColor3,

          body:
      Center(
      child: Stack(clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          ScaleTransition(scale: scale,
            child: Container(
              width: 501,
              height: 501,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.yellow
              ),),),
          ScaleTransition(
            scale: scale,
            child: Container(
              width: 500,
              height: 500,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey

              ),
            ),), ScaleTransition(
            scale: scale,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xCC4F5962),
              ),),
          ),
        ],
      ),
    ));
  }

}
