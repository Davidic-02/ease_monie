import 'package:ease_monie/bloc/flutterwave/flutterwave_bloc.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_event.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_state.dart';
import 'package:ease_monie/components/constant.dart';
import 'package:ease_monie/components/custom_text_field.dart';
import 'package:ease_monie/data/models/bank_model.dart';
import 'package:ease_monie/screens/confirmation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class FlutterWavetransfer extends HookWidget {
  const FlutterWavetransfer({super.key});

  void _triggerVerification(BuildContext context, String accountNumber, Bank? bank) {
    if (accountNumber.length == 10 && bank != null) {
      print('🔥 AUTO-VERIFYING: $accountNumber with ${bank.name}');
      context.read<BankBloc>().add(
        ResolveAccount(
          accountNumber: accountNumber.trim(),
          bank: bank,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedBank = useState<Bank?>(null);
    final accountController = useTextEditingController();
    final searchController = useTextEditingController();
    final showDropdown = useState(false);
    final filteredBanks = useState<List<Bank>>([]);

    // 🔥 CLEAR EVERYTHING when screen is mounted/returned to
    useEffect(() {
      print('🧹 CLEARING FORM - Screen mounted/returned');
      selectedBank.value = null;
      accountController.clear();
      searchController.clear();
      showDropdown.value = false;

      // Reset BLoC state to clear any verification results
      context.read<BankBloc>().add(ResetToFormState());

      // 🔥 CLEANUP when widget is disposed (navigating away)
      return () {
        print('🧹 DISPOSING - Navigating away from screen');
        accountController.clear();
        searchController.clear();
        selectedBank.value = null;
        context.read<BankBloc>().add(ResetToFormState());
      };
    }, []);

    return BlocBuilder<BankBloc, BankState>(
      builder: (context, bankState) {
        final List<Bank> availableBanks;
        if (bankState is BankLoaded) {
          availableBanks = bankState.banks;
        } else if (bankState is AccountResolved) {
          availableBanks = bankState.banks;
        } else if (bankState is BankError) {
          availableBanks = bankState.banks;
        } else {
          availableBanks = [];
        }

        // Update filtered banks when available banks change
        if (filteredBanks.value.isEmpty && availableBanks.isNotEmpty) {
          filteredBanks.value = availableBanks;
        }

        print('🎯 STATE: ${bankState.runtimeType}');
        print('🎯 BANKS: ${availableBanks.length}');
        print('🎯 SELECTED: ${selectedBank.value?.name ?? "None"}');
        print('🎯 ACCOUNT: ${accountController.text}');

        return GestureDetector(
          onTap: () {
            // Close dropdown when tapping outside
            if (showDropdown.value) {
              showDropdown.value = false;
              searchController.clear();
              filteredBanks.value = availableBanks;
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Input Your Account Number',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Account Number Field - AUTO VERIFIES
                      CustomTextField(
                        controller: accountController,
                        label: "Account Number",
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          print('📝 Account changed: $value');
                          // INSTANT VERIFICATION when 10 digits
                          if (value.length == 10 && selectedBank.value != null) {
                            _triggerVerification(context, value, selectedBank.value);
                          }
                          // Clear success/error when user types again
                          else if (value.length != 10 && (bankState is AccountResolved || bankState is BankError)) {
                            context.read<BankBloc>().add(ResetToFormState());
                          }
                        },
                      ),
                      const SizedBox(height: 20),

                      // Searchable Bank Dropdown
                      if (availableBanks.isNotEmpty) ...[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Search Field
                            GestureDetector(
                              onTap: () {
                                showDropdown.value = true;
                                filteredBanks.value = availableBanks;
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        selectedBank.value?.name ?? 'Select Bank',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: selectedBank.value != null
                                              ? Colors.black87
                                              : Colors.grey.shade600,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      showDropdown.value
                                          ? Icons.arrow_drop_up
                                          : Icons.arrow_drop_down,
                                      color: Colors.grey.shade700,
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // Dropdown with Search
                            if (showDropdown.value) ...[
                              const SizedBox(height: 8),
                              Container(
                                height: 300,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey.shade300),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    // Search Input
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: TextField(
                                        controller: searchController,
                                        autofocus: true,
                                        decoration: InputDecoration(
                                          hintText: 'Search banks...',
                                          prefixIcon: const Icon(Icons.search),
                                          suffixIcon: searchController.text.isNotEmpty
                                              ? IconButton(
                                            icon: const Icon(Icons.clear),
                                            onPressed: () {
                                              searchController.clear();
                                              filteredBanks.value = availableBanks;
                                            },
                                          )
                                              : null,
                                          filled: true,
                                          fillColor: Colors.grey.shade100,
                                          contentPadding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 12,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8),
                                            borderSide: BorderSide.none,
                                          ),
                                        ),
                                        onChanged: (value) {
                                          if (value.isEmpty) {
                                            filteredBanks.value = availableBanks;
                                          } else {
                                            filteredBanks.value = availableBanks
                                                .where((bank) => bank.name
                                                .toLowerCase()
                                                .contains(value.toLowerCase()))
                                                .toList();
                                          }
                                        },
                                      ),
                                    ),

                                    const Divider(height: 1),

                                    // Bank List
                                    Expanded(
                                      child: filteredBanks.value.isEmpty
                                          ? Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(20),
                                          child: Text(
                                            'No banks found',
                                            style: TextStyle(
                                              color: Colors.grey.shade600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      )
                                          : ListView.builder(
                                        itemCount: filteredBanks.value.length,
                                        itemBuilder: (context, index) {
                                          final bank = filteredBanks.value[index];
                                          final isSelected = selectedBank.value?.code == bank.code;

                                          return InkWell(
                                            onTap: () {
                                              print('🏦 Bank selected: ${bank.name}');
                                              selectedBank.value = bank;
                                              showDropdown.value = false;
                                              searchController.clear();
                                              filteredBanks.value = availableBanks;

                                              // INSTANT VERIFICATION when bank selected
                                              if (accountController.text.length == 10) {
                                                _triggerVerification(
                                                  context,
                                                  accountController.text,
                                                  bank,
                                                );
                                              }
                                              // Clear success/error when user changes bank
                                              else if (bankState is AccountResolved ||
                                                  bankState is BankError) {
                                                context.read<BankBloc>().add(ResetToFormState());
                                              }
                                            },
                                            child: Container(
                                              color: isSelected
                                                  ? Colors.green.shade50
                                                  : Colors.transparent,
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 12,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      bank.name,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight: isSelected
                                                            ? FontWeight.w600
                                                            : FontWeight.normal,
                                                        color: isSelected
                                                            ? Colors.green.shade700
                                                            : Colors.black87,
                                                      ),
                                                    ),
                                                  ),
                                                  if (isSelected)
                                                    Icon(
                                                      Icons.check_circle,
                                                      color: Colors.green.shade700,
                                                      size: 20,
                                                    ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),

                  // Loading Overlay
                  if (bankState is BankLoading)
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 20),

              // ✅ SUCCESS: Show verified details with ONLY Continue button
              if (bankState is AccountResolved) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 24),
                          SizedBox(width: 8),
                          Text(
                            "Account Verified ✓",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: myColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Account Name: ${bankState.response.data.accountName}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Account Number: ${accountController.text}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        "Bank: ${selectedBank.value?.name ?? ''}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // ONLY ONE BUTTON - Continue Transfer
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigate to confirmation screen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ConfirmationScreen(
                                  accountName: bankState.response.data.accountName,
                                  accountNumber: accountController.text,
                                  bank: selectedBank.value!,
                                ),
                              ),
                            ).then((_) {
                              // 🔥 CLEAR EVERYTHING when returning from confirmation screen
                              print('🧹 CLEARING - Returned from confirmation screen');
                              accountController.clear();
                              selectedBank.value = null;
                              context.read<BankBloc>().add(ResetToFormState());
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            "Continue Transfer",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          "Change account number or bank above to verify another account",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // ❌ ERROR: Show error - user can just change inputs to retry
              if (bankState is BankError) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.error, color: Colors.red, size: 24),
                          SizedBox(width: 8),
                          Text(
                            "Verification Failed",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        bankState.message,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.info_outline,
                              color: Colors.orange.shade800,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Change the account number or bank above - it will auto-verify again",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.orange.shade900,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}