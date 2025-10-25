import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/bank_transfer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class BankToBank extends HookWidget {
  const BankToBank({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedBank = useState<String?>(null);

    final banks = [
      {'name': 'Byline Bank', 'icon': Icons.account_balance},
      {'name': 'Shamrock Bank', 'icon': Icons.account_balance_wallet},
      {'name': 'M & T', 'icon': Icons.monetization_on},
      {'name': 'Trust Financial', 'icon': Icons.savings},
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                CustomTopBar(title: 'Bank Transfer'),

                const SizedBox(height: 40),

                const Text(
                  'Transfer to Bank',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Search or select recipient bank',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

                // Search field
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for banks...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: const Color(0xFFF5F5F5),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Popular Banks',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // Bank list
                ...banks.map((bank) => Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: _buildBankOption(
                    value: selectedBank.value == bank['name'],
                    icon: bank['icon'] as IconData,
                    label: bank['name'] as String,
                    onChanged: () {
                      selectedBank.value = bank['name'] as String;
                    },
                  ),
                )).toList(),

                const SizedBox(height: 40),

                // Continue button
                SizedBox(
                  width: double.infinity,
                  child: selectedBank.value != null
                      ? ReusableButton(
                    text: 'Continue',
                    onPressed: () {
                      // Navigate to next screen with selected bank
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankTransfer(
                            selectedBank: selectedBank.value!,
                          ),
                        ),
                      );
                    },
                  )
                      : Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBankOption({
    required bool value,
    required IconData icon,
    required String label,
    required VoidCallback onChanged,
  }) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value ? Colors.blue : Colors.grey.shade300,
            width: value ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: value ? Colors.blue.shade50 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: value ? Colors.blue : Colors.grey[600],
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: value ? Colors.blue : Colors.black,
                ),
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value ? Colors.blue : Colors.transparent,
                border: Border.all(
                  color: value ? Colors.blue : Colors.grey,
                  width: 2,
                ),
              ),
              child: value
                  ? const Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
                  : null,
            ),
          ],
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

