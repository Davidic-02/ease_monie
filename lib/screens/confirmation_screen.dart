import 'package:ease_monie/components/custom_text_field.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ConfirmationScreen extends HookWidget {
  final String accountName;
  final String accountNumber;
  final Bank bank;

  const ConfirmationScreen({
    Key? key,
    required this.accountName,
    required this.accountNumber,
    required this.bank,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final amountController = useTextEditingController();
    final narrationController = useTextEditingController();
    final isProcessing = useState(false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Transfer'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipient Details Section
            const Text(
              'Recipient Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                    icon: Icons.person,
                    label: 'Account Name',
                    value: accountName,
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    icon: Icons.account_balance_wallet,
                    label: 'Account Number',
                    value: accountNumber,
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    icon: Icons.account_balance,
                    label: 'Bank',
                    value: bank.name,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Transfer Details Section
            const Text(
              'Transfer Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            CustomTextField(
              controller: amountController,
              label: "Amount",
              keyboardType: TextInputType.number,
              prefixIcon: const Icon(Icons.attach_money),
              hint: "Enter amount to transfer",
            ),

            const SizedBox(height: 16),

            CustomTextField(
              controller: narrationController,
              label: "Narration (Optional)",
              keyboardType: TextInputType.text,
              prefixIcon: const Icon(Icons.note),
              hint: "What's this payment for?",
              maxLines: 3,
            ),

            const SizedBox(height: 32),

            // Fee Information
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue.shade700),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'A transaction fee may apply based on your bank and amount',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Action Buttons
            if (isProcessing.value)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Processing transfer...'),
                  ],
                ),
              )
            else
              Column(
                children: [
                  ReusableButton(
                    text: 'Proceed to Pay',
                    onPressed: () {
                      if (amountController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please enter an amount'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      final amount = double.tryParse(amountController.text);
                      if (amount == null || amount <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please enter a valid amount'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      // Show confirmation dialog
                      _showConfirmationDialog(
                        context: context,
                        amount: amount,
                        accountName: accountName,
                        accountNumber: accountNumber,
                        bankName: bank.name,
                        narration: narrationController.text,
                        onConfirm: () {
                          isProcessing.value = true;
                          // TODO: Implement actual transfer logic here
                          // Example:
                          // context.read<TransferBloc>().add(
                          //   InitiateTransfer(
                          //     amount: amount,
                          //     accountNumber: accountNumber,
                          //     bank: bank,
                          //     narration: narrationController.text,
                          //   ),
                          // );

                          // Simulate processing (remove this in production)
                          Future.delayed(const Duration(seconds: 2), () {
                            isProcessing.value = false;
                            _showSuccessDialog(context, amount);
                          });
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: const Text('Cancel'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.green, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showConfirmationDialog({
    required BuildContext context,
    required double amount,
    required String accountName,
    required String accountNumber,
    required String bankName,
    required String narration,
    required VoidCallback onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Transfer'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'You are about to transfer:',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            Text(
              '₦${amount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            _buildDialogRow('To:', accountName),
            _buildDialogRow('Account:', accountNumber),
            _buildDialogRow('Bank:', bankName),
            if (narration.isNotEmpty)
              _buildDialogRow('Narration:', narration),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            child: const Text(
              'Confirm',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, double amount) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 64,
            ),
            const SizedBox(height: 16),
            const Text(
              'Transfer Successful!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '₦${amount.toStringAsFixed(2)} has been sent to $accountName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              // Go back to home or previous screens
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              minimumSize: const Size(double.infinity, 45),
            ),
            child: const Text(
              'Done',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}