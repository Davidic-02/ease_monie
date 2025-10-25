import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/components/bottom_navbar.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:ease_monie/screens/change_pin.dart';
import 'package:ease_monie/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CardsScreen extends HookWidget {
  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final userRepository = RepositoryProvider.of<UserRepository>(context);
    final currentPage = useState(0);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20), // 👈 one global padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildProfileAvatar(),
                  Text(
                    'My Cards',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: myColor,
                    ),
                  ),
                  _buildNotificationAvatar(),
                ],
              ),

              const SizedBox(height: 40),

              // Cards
              SizedBox(
                height: 220,
                child: PageView.builder(
                  controller: pageController,
                  onPageChanged: (index) {
                    currentPage.value = index;
                  },
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return _buildCard(index, context);
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Page indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(2, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage.value == index ? 24 : 8,
                    height: 5,
                    decoration: BoxDecoration(
                      color: currentPage.value == index ? Colors.blue : Colors.grey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 20),

              // Credit Limit & Status
              Row(
                children: [
                  Expanded(
                    child: _buildActionContainer(
                      label: 'Credit Limit',
                      label2: '271.00',
                      color: Colors.green,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildActionContainer(
                      label: 'Card Status',
                      label2: 'Active',
                      color: Colors.red,
                      onTap: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Card Actions Section
              const Text(
                'Card Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),

              _buildActionButton(
                icon: Icons.security,
                label: 'Change Pin',
                color: Colors.green,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return ChangePin();
                  }));
                },
                useToggle: false,
              ),
              const SizedBox(height: 12),

              _buildActionButton(
                icon: Icons.lock,
                label: 'Lock Card',
                color: Colors.red,
                onTap: () {},
                useToggle: true,
              ),
              const SizedBox(height: 12),

              _buildActionButton(
                icon: Icons.visibility,
                label: 'Deactivate Card',
                color: Colors.blue,
                onTap: () {
                  },
                useToggle: true,
              ),

              const SizedBox(height: 30),
              ReusableButton(text: 'Save', onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)
                {
                  return MainScreen(userRepository: userRepository);
                }));  }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return Stack(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage('assets/profilepic.png'),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10),
            ),
            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
            child: const Text(
              '3',
              style: TextStyle(color: Colors.white, fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationAvatar() {
    return Stack(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.grey,
          child: Icon(Icons.notifications, color: Colors.white, size: 22),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.8),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
            child: const Text(
              '3',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(int index, BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Card ${index + 1} tapped')),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              Image.asset(
                'assets/fourth.png',
                width: double.infinity,
                height: 215,
                fit: BoxFit.cover,
              ),
              if (index == 0)
                Positioned(
                  left: 16,
                  top: 16,
                  child: BlocBuilder<UserBloc, UserState>(
                    builder: (context, state) {
                      if (state is UserLoading) {
                        return const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        );
                      } else if (state is UserLoaded) {
                        final cnic = state.user.cnic;
                        final maskedCnic =
                        cnic.length > 8 ? "*" * 8 + cnic.substring(8) : cnic;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Available Balance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              maskedCnic,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Valid From 28/25      Valid Thru 10/30',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                                shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                              ),
                            ),
                            const SizedBox(height: 40),
                            const Text(
                              'Card Holder',
                              style: TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              state.user.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                              ),
                            ),
                          ],
                        );
                      } else if (state is UserError) {
                        return const Text(
                          "Error loading user",
                          style: TextStyle(color: Colors.red),
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                )
              else
                const Positioned(
                  left: 16,
                  bottom: 16,
                  child: Text(
                    "Savings Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool useToggle,
  }) {
    final isToggled = useState(false);

    return GestureDetector(
      onTap: useToggle ? null : onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey.shade100,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            useToggle
                ? Switch(
              value: isToggled.value,
              onChanged: (val) {
                isToggled.value = val;
              },
              activeColor: Colors.white,
              activeTrackColor: Colors.blue,
              inactiveThumbColor: Colors.grey,
              inactiveTrackColor: Colors.white54,
            )
                : Icon(Icons.arrow_forward_ios, color: color, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildActionContainer({
    required String label,
    required String label2,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  label2,
                  style: TextStyle(
                    fontSize: 18,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'USD',
                  style: TextStyle(
                    fontSize: 12,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
