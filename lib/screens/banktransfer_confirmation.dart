import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/confirmation2.dart';
import 'package:ease_monie/screens/confirmation3.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class BanktransferConfirmation extends HookWidget {
  final String bank;
  final String cardHolder;
  final String cardNumber;
  final String mmYY;
  final String cvv;
  final String amount;
  final String purpose;

  const BanktransferConfirmation({
    super.key,
    required this.bank,
    required this.cardHolder,
    required this.cardNumber,
    required this.mmYY,
    required this.cvv,
    required this.amount,
    required this.purpose,
  });

  @override
  Widget build(BuildContext context) {
    final isProcessing = useState(false);
    final onSelected = useState(true);
    final parsedAmount = double.tryParse(amount) ?? 0.0; // Fixed: parse to double
    final fee = parsedAmount * 0.02; // Example: 2% fee
    final total = parsedAmount + fee;

    return Scaffold(
      body:
        SafeArea(child:
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTopBar(title: 'Confirmation'),
            SizedBox(height: 30,),
            Text(
              'Recipient',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/profilepic.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cardHolder,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          cardNumber,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(Icons.edit, size: 24, color: Colors.grey),
                ],
              ),
            ),

            SizedBox(height: 40),

            Text(
              'Bank',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(),
                  const SizedBox(width: 16),
                  Expanded(child: Text(bank)),
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: onSelected.value ? Colors.blue : Colors.grey,
                        width: 2,
                      ),
                    ),
                    child: onSelected.value
                        ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue,
                        ),
                      ),
                    )
                        : null,
                  ),
                ],
              ),
            ),

            SizedBox(height: 70),

            Text(
              'Transfer Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            // Transfer Details Section
            Column(
              children: [

                SizedBox(height: 10),

                // Grey container with exactly 3 rows
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      // Row 1: Card Type
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Transfer Amount",
                            style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                          ),
                          Text(
                            "\$${parsedAmount.toString()}",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),

                      Divider(color: Colors.grey.shade300, height: 20),

                      // Row 2: Transfer Fee
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Transfer Fee",
                            style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                          ),
                          Text(
                            "\$${fee.toStringAsFixed(2)} USD",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),

                      Divider(color: Colors.grey.shade300, height: 20),

                      // Row 3: Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total",
                            style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                          ),
                          Text(
                            "\$${total.toStringAsFixed(2)} USD",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
                ReusableButton(text: 'Continue', onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return Confirmation2(receiverName: cardHolder, accountNumber: cardNumber,  purpose: purpose, amount: amount);
                  }));
                })
              ],
            )
          ],
        ),
      ),
    ));
  }
}