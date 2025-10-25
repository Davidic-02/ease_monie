import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/screens/confirmation2.dart';
import 'package:ease_monie/screens/home.dart';
import 'package:ease_monie/components/bottom_navbar.dart'; // Import your MainScreen
import 'package:ease_monie/data/repos/user_repo.dart'; // Import UserRepository
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/components/resuable.dart';

class Confirmation3 extends HookWidget {
  final String receiverName;
  final String accountNumber;
  final String mobileNumber;
  final String purpose;
  final String amount;

  const Confirmation3({
    super.key,
    required this.receiverName,
    required this.accountNumber,
    this.mobileNumber = '081-3136-4466',
    required this.purpose,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    final parsedAmount = double.tryParse(amount) ?? 0.0;
    final double fee = parsedAmount * 0.1;
    final pageController = usePageController();
    final currentPage = useState(0);

    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 70),
             CustomTopBar(title: 'Confirmation'),
                  const SizedBox(height: 40),
                  Text(
                    'Payment Successful',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      color: myColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Transfer Success Subtitle
                  Text(
                    'Your payment has been processed successfully',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/success.png',
                      width: double.infinity, // take max width
                      height: screenHeight * 0.35, // 35% of screen height
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Continue Button
                  ReusableButton(
                    text: 'Back to Home',
                    onPressed: () {
                      // Get UserRepository from the context
                      final userRepository = RepositoryProvider.of<UserRepository>(context);

                      // Navigate back to MainScreen with bottom navigation
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MainScreen(userRepository: userRepository),
                        ),
                            (route) => false, // Remove all previous routes
                      );
                    },
                  ),
                ],
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required Color iconColor,
    Color? background,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: background ?? Colors.grey.shade300,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }
}