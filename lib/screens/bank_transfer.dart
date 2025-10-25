import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/components/reusable_textfield.dart';
import 'package:ease_monie/components/vertical_gap.dart';
import 'package:ease_monie/screens/banktransfer_confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class BankTransfer extends HookWidget {
  final String selectedBank;

  const BankTransfer({super.key, required this.selectedBank});

  @override
  Widget build(BuildContext context) {
    final selectedAmount = useState<int?>(null);
    final amounts = [100, 200, 300, 400, 500, 600];

    // Controllers
    final cardHolderController = useTextEditingController();
    final cardNumberController = useTextEditingController();
    final mmyyController = useTextEditingController();
    final ccvController = useTextEditingController();
    final amountController = useTextEditingController(); // new
    final purposeController = useTextEditingController(); // new

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTopBar(title: 'Bank Transfer'),

                const SizedBox(height: 20),

                const Text(
                  'Transfer to Bank',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ReusableTextfield(
                  controller: cardHolderController,
                  hint: 'Card Holder',
                ),
                const SizedBox(height: 10),

                ReusableTextfield(
                  controller: cardNumberController,
                  hint: 'Card Number',
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: ReusableTextfield(
                        controller: mmyyController,
                        hint: 'MM/YY',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ReusableTextfield(
                        controller: ccvController,
                        hint: 'CVV',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  'Enter Amount',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                ReusableTextfield(
                  controller: amountController,
                  hint: 'Amount',
                ),

SizedBox(height: 20,),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: amounts.map((amount) {
                      final isSelected = selectedAmount.value == amount;
                      return GestureDetector(
                        onTap: () {
                          selectedAmount.value = amount;
                          amountController.text = amount.toString();
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.only(right: 30),
                          padding: EdgeInsets.symmetric(
                            vertical: isSelected ? 30 : 20,
                            horizontal: isSelected ? 40 : 20,
                          ),
                          decoration: BoxDecoration(
                            color:  Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                             color: isSelected ? Colors.blue : Colors.white,
                              width: isSelected ? 1.5 : 1.0, // thicker border
                            ),
                            //boxShadow: isSelected
                              //  ? [
                             // BoxShadow(
                              //  color: Colors.blue.withOpacity(0.3),
                               // blurRadius: 10,
                              //  offset: const Offset(0, 4),
                            //  )
                           // ]
                               // : [],
                          ),
                          child: Text(
                            "₦$amount",
                            style: TextStyle(
                              fontSize: isSelected ? 18 : 16, // bigger text
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Payment Purpose',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ReusableTextfield(
                  controller: purposeController,
                  hint: 'Purpose of Payment',
                ),

                const SizedBox(height: 20),


                    ReusableButton(
                      text: 'Continue',
                      onPressed: () {

                        if (cardHolderController.text.isEmpty ||
                            cardNumberController.text.isEmpty ||
                            mmyyController.text.isEmpty ||
                            ccvController.text.isEmpty ||
                            amountController.text.isEmpty ||
                            purposeController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('⚠️ Please fill in all fields'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } else {
                          // All good → navigate
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => BanktransferConfirmation(
                                bank: selectedBank,
                                cardHolder: cardHolderController.text,
                                cardNumber: cardNumberController.text,
                                mmYY: mmyyController.text,
                                cvv: ccvController.text,
                                amount: amountController.text,
                                purpose: purposeController.text,
                              ),
                            ),
                          );
                        }

                      },



                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
