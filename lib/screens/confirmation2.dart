import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_state.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/confirmation3.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Confirmation2 extends HookWidget {
  final String receiverName;
  final String accountNumber;
  final String mobileNumber;
  final String purpose;
  final String amount;

  const Confirmation2({
    super.key,
    required this.receiverName,
    required this.accountNumber,
     this.mobileNumber = '081-3136-4466',
    required this.purpose,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    // 🔹 Parse amount safely
    final parsedAmount = double.tryParse(amount) ?? 0.0;
    final fee = parsedAmount * 0.1;
    final total = parsedAmount + fee;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: BlocBuilder<UserBloc, UserState>(
            builder: (context, state) {
              if (state is UserLoaded) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  CustomTopBar(title: 'Confirmation'),
                    const SizedBox(height: 40),

                    // 🔹 Header
                    const Text(
                      'Are you sure?',
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'We care about your privacy. Please make sure you want to transfer money.',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 90),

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
                            Text(
                              receiverName,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              accountNumber,
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 20),

                            // 🔹 Transaction Status
                            Chip(
                              label: const Text(
                                'Transaction Status: Pending',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: Colors.red.shade50,
                              labelStyle:
                              TextStyle(color: Colors.red.shade400),
                            ),
                            const SizedBox(height: 20),

                            // 🔹 Amount Display
                            RichText(
                              text: TextSpan(
                                text: '\$${parsedAmount.toStringAsFixed(2)} ',
                                style: const TextStyle(
                                    fontSize: 18, color: Colors.black),
                                children: [
                                  TextSpan(
                                    text: 'USD',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey.shade600),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  "Card Type",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey),
                                ),
                                Text(
                                  "Debit Card",
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            const Divider(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Transfer Fee",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey),
                                ),
                                Text(
                                  "\$${fee.toStringAsFixed(2)} USD",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Total",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey),
                                ),
                                Text(
                                  "\$${total.toStringAsFixed(2)} USD",
                                  style: const TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),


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

                    const SizedBox(height: 40),
                    ReusableButton(text: 'Continue', onPressed: (){
Navigator.push(context, MaterialPageRoute(builder: (context){
  return Confirmation3(receiverName: receiverName, accountNumber: accountNumber, mobileNumber: mobileNumber, purpose: purpose, amount: amount);
}));
                    }),
                  ]);
              }

              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade200,
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }
}
