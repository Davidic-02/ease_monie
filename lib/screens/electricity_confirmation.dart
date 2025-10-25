import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/screens/confirmation2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/horizontal_services.dart';
import 'package:ease_monie/components/recent_transferlist.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:flutter/services.dart';

// 🔹 Custom fill color for inputs
const Color inputFill = Color(0xFFF5F5F5);

class ElectricityConfirmation extends HookWidget {
  final String accountName;
  final String meterNumber;
  final String electricityProvider;
  final String? amount; // Made optional with default

  const ElectricityConfirmation({
    super.key,
    required this.accountName,
    required this.meterNumber,
    required this.electricityProvider,
    this.amount = "100.00", // Default amount
  });

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentPage = useState(0);

    // Parse amount and calculate fee
    final parsedAmount = double.tryParse(amount ?? "0") ?? 0.0;
    final fee = parsedAmount * 0.1; // 10% fee
    final total = parsedAmount + fee;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserLoaded) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 70),

                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _circleButton(
                        icon: Icons.arrow_back_ios_new,
                        iconColor: Colors.black38,
                        onTap: () => Navigator.pop(context),
                      ),
                      const Text(
                        'Confirmation',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      _circleButton(
                        icon: Icons.notifications,
                        iconColor: Colors.black38,
                        onTap: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // 🔹 Header Text
                  const Text(
                    'Are you sure?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'We care about your privacy. Please make sure you want to pay your ${electricityProvider.toLowerCase()} bill.',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 90),

                  // Main Card with Profile Picture Overlay
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Card(
                        color: Colors.grey.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              const SizedBox(height: 40), // Space for profile picture

                              // Account Name
                              Text(
                                accountName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),

                              // Meter Number
                              Text(
                                'Meter: $meterNumber',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 20),

                              // 🔹 Transaction Status
                              Chip(
                                label: const Text(
                                  'Payment Status: Pending',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                backgroundColor: Colors.orange.shade50,
                                labelStyle: TextStyle(color: Colors.orange.shade600),
                              ),
                              const SizedBox(height: 20),

                              // 🔹 Amount Display
                              RichText(
                                text: TextSpan(
                                  text: '\$${parsedAmount.toStringAsFixed(2)} ',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'USD',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade600,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // 🔹 Provider
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Provider",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    electricityProvider,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                              const Divider(height: 30),

                              // 🔹 Payment Method
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text(
                                    "Payment Method",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    "Debit Card",
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                              const Divider(height: 30),

                              // 🔹 Service Fee
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Service Fee",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    "\$${fee.toStringAsFixed(2)} USD",
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),

                              // 🔹 Total
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Total",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  Text(
                                    "\$${total.toStringAsFixed(2)} USD",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Profile Picture Overlay
                      Positioned(
                        top: -40, // negative to move above card
                        left: 0,
                        right: 0,
                        child: Center(
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: ClipOval(
                              child: Image.asset(
                                'assets/profilepic.png',
                                width: 56,
                                height: 56,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 70),

                  // Continue Button
                  ReusableButton(
                    text: 'Continue',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Confirmation2(
                              receiverName: accountName,
                              accountNumber: meterNumber,
                              mobileNumber: "", // Empty since not needed for electricity
                              purpose: "Electricity Bill Payment - $electricityProvider",
                              amount: parsedAmount.toString(),
                            );
                          },
                        ),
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