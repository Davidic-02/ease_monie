import 'package:ease_monie/bloc/maps/maps_bloc.dart';
import 'package:ease_monie/screens/map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/screens/home.dart';
import 'package:ease_monie/data/repos/user_repo.dart';

class MainScreen extends HookWidget {
  final UserRepository userRepository;
  const MainScreen({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState(0);

    final screens = [
      Home(),
      BlocProvider.value(
        value: context.read<MapBloc>(),
        child: MapScreen(),
      ),

      Home(),
      Home(),
      Home(),
    ];

    return Scaffold(
      body: screens[currentIndex.value],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex.value,
        onTap: (index) => currentIndex.value = index,
        showSelectedLabels: false,   // 👈 hide labels
        showUnselectedLabels: false, // 👈 hide labels
        type: BottomNavigationBarType.fixed, // 👈 important for 5+ items
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Location",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: "Scan",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: "Trends",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_vert),
            label: "More",
          ),
        ],
      ),
    );
  }
}
