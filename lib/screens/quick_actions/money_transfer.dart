import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/custom_topbar.dart';
import 'package:ease_monie/components/flutter_wavetransfer.dart';
import 'package:ease_monie/components/horizontal_services.dart';
import 'package:ease_monie/components/make_newtransfer.dart';
import 'package:ease_monie/components/recent_transferlist.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

// 🔹 Custom fill color for inputs
const Color inputFill = Color(0xFFF5F5F5);

class MoneyTransfer extends HookWidget {
  const MoneyTransfer({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState<int>(0);

    // 🔹 Controllers (kept as requested)
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final mobileController = useTextEditingController();
    final passwordController = useTextEditingController();
    final purpose = useTextEditingController();
    final isPasswordVisible = useState(false);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 0),
              CustomTopBar(title: 'Fintech'),
              const SizedBox(height: 30),

              // 🔹 Search Field
              TextField(
                decoration: InputDecoration(
                  hintText: "Search...",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: inputFill,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  debugPrint("Searching for: $value");
                },
              ),
              const SizedBox(height: 30),

              const Text(
                'Recent Transfers',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),

              // 🔹 Recent Transfers Horizontal List
              HorizontalServices(
                itemCount: RecentTransfer.length,
                itemBuilder: (index) {
                  final transfer = RecentTransfer[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SizedBox(
                      width: 130,
                      height: 130,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(transfer.image),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            transfer.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            transfer.amount,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                onTap: (index) {
                  final tapped = RecentTransfer[index];
                  debugPrint("Tapped on ${tapped.name} - ${tapped.amount}");
                },
              ),

              const SizedBox(height: 50),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => selectedIndex.value = 0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                        "Flutterwave Transfer",
                          style: TextStyle(
                            fontWeight: selectedIndex.value == 0
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: selectedIndex.value == 0
                                ? Colors.blue
                                : Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (selectedIndex.value == 0)
                          Container(
                            height: 3,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () => selectedIndex.value = 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Make New Transfer",
                          style: TextStyle(
                            fontWeight: selectedIndex.value == 1
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: selectedIndex.value == 1
                                ? Colors.blue
                                : Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (selectedIndex.value == 1)
                          Container(
                            height: 3,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              if (selectedIndex.value == 0) ...[
                FlutterWavetransfer(),
              ] else ...[
                MakeNewtransfer(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 Bottom Sheet for Amount Input
class BottomInputSheet extends StatefulWidget {
  final String receiverName;
  final String accountNumber;
  final String mobileNumber;
  final String purpose;

  const BottomInputSheet({
    super.key,
    required this.receiverName,
    required this.accountNumber,
    required this.mobileNumber,
    required this.purpose,
  });

  @override
  State<BottomInputSheet> createState() => _BottomInputSheetState();
}

class _BottomInputSheetState extends State<BottomInputSheet> {
  final TextEditingController amountController = TextEditingController();
  final List<int> quickAmounts = [500, 1000, 2000, 5000];
  int? selectedQuickAmount;

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    // Validate amount
    if (amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter an amount"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final amount = int.tryParse(amountController.text);
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid amount"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Close bottom sheet and navigate
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return Confirmation(
            receiverName: widget.receiverName,
            accountNumber: widget.accountNumber,
            mobileNumber: widget.mobileNumber,
            purpose: widget.purpose,
            amount: amountController.text,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with close button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Enter Amount",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Amount Input Field
          TextField(
            controller: amountController,
            keyboardType: const TextInputType.numberWithOptions(
              signed: false,
              decimal: false,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              labelText: "Amount",
              prefixText: "₦ ",
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.blue, width: 2),
              ),
            ),
            onChanged: (value) {
              setState(() {
                selectedQuickAmount = null;
              });
            },
          ),
          const SizedBox(height: 20),

          // Quick Actions
          const Text(
            "Quick Actions",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: quickAmounts.map((amount) {
              final isSelected = selectedQuickAmount == amount;
              return ChoiceChip(
                label: Text(
                  "₦$amount",
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                selected: isSelected,
                selectedColor: Colors.blue,
                backgroundColor: Colors.grey[200],
                onSelected: (_) {
                  setState(() {
                    selectedQuickAmount = amount;
                    amountController.text = amount.toString();
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 24),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ReusableButton(
              onPressed: _handleSubmit,
              text: "Continue",
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}