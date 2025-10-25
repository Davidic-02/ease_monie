import 'package:ease_monie/components/custom_checkbox.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/electricity_confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Paybill extends HookWidget {
  const Paybill({super.key});

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);

    final selectedBill = useState<String?>(null);

    final electricityMeterController = useTextEditingController();
    final electricityNameController = useTextEditingController();
    final waterCustomerIdController = useTextEditingController();
    final othersController = useTextEditingController();

    const Color inputFill = Color(0xFFF5F5F5);
    final selectedProvider = useState<String?>(null);

    final providers = [
      "Ikeja Electric",
      "Eko Electric",
      "Abuja Disco",
      "Kano Disco",
      "Port Harcourt Disco",
    ];

    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
          child:
          SingleChildScrollView(child:
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 70),

              // Top Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleButton(
                    icon: Icons.arrow_back_ios_new,
                    iconColor: Colors.black38,
                    onTap: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Pay Bills',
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
              const Text(
                'Your Bills',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Bill options with circular blue checkboxes
              _buildBillOption(
                value: selectedBill.value == 'internet',
                icon: Icons.receipt_long,
                label: 'Internet Bill',
                onChanged: (bool? newValue) {
                  selectedBill.value = newValue == true ? "internet" : null;
                },
              ),
              const SizedBox(height: 20),

              _buildBillOption(
                value: selectedBill.value == "electricity",
                icon: Icons.electric_bolt,
                label: 'Electricity Bill',
                onChanged: (bool? newValue) {
                  selectedBill.value = newValue == true ? "electricity" : null;
                },
              ),
              const SizedBox(height: 20),

              _buildBillOption(
                value: selectedBill.value == "water",
                icon: Icons.water_drop,
                label: 'Water Bill',
                onChanged: (bool? newValue) {
                  selectedBill.value = newValue == true ? "water" : null;
                },
              ),
              const SizedBox(height: 20),

              _buildBillOption(
                value: selectedBill.value == "others",
                icon: Icons.more_horiz,
                label: 'Others',
                onChanged: (bool? newValue) {
                  selectedBill.value = newValue == true ? "others" : null;
                },
              ),

              const SizedBox(height: 30),

              // INTERNET FORM
              if (selectedBill.value == 'internet') ...[
                const Text(
                  'Internet Bill Details',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                _buildField(controller: nameController, label: "Name"),
                const SizedBox(height: 10),
                _buildField(
                  controller: emailController,
                  label: "Account Number",
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: passwordController,
                        obscureText: !isPasswordVisible.value,
                        decoration: InputDecoration(
                          labelText: "Password",
                          labelStyle: const TextStyle(color: Colors.blue),
                          filled: true,
                          fillColor: inputFill,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey[700],
                            ),
                            onPressed: () {
                              isPasswordVisible.value =
                              !isPasswordVisible.value;
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _rectangleButton(
                      icon: Icons.fingerprint,
                      iconColor: Colors.grey[800]!,
                      background: Colors.grey[300]!,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Fingerprint tapped"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ReusableButton(
                  text: 'Next',
                  onPressed: () {
                    // Navigate to internet bill confirmation
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Internet bill form submitted")),
                    );
                  },
                ),
              ]

              // ELECTRICITY FORM
              else if (selectedBill.value == "electricity") ...[
                const Text(
                  "Electricity Bill Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  value: selectedProvider.value,
                  decoration: InputDecoration(
                    labelText: "Select Provider",
                    labelStyle: const TextStyle(color: Colors.blue),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: inputFill,
                  ),
                  items: providers.map((provider) {
                    return DropdownMenuItem(
                      value: provider,
                      child: Text(provider),
                    );
                  }).toList(),
                  onChanged: (value) {
                    selectedProvider.value = value;
                  },
                ),
                const SizedBox(height: 10),

                _buildField(
                  controller: electricityNameController,
                  label: "Account Holder",
                ),
                const SizedBox(height: 10),

                _buildField(
                  controller: electricityMeterController,
                  label: "Meter Number",
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),
                ReusableButton(
                  text: "Next",
                  onPressed: () {
                    if (selectedProvider.value == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please select a provider")),
                      );
                      return;
                    }

                    if (electricityNameController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please enter account holder name")),
                      );
                      return;
                    }

                    if (electricityMeterController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please enter meter number")),
                      );
                      return;
                    }

                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                          return ElectricityConfirmation(
                            accountName: electricityNameController.text,
                            meterNumber: electricityMeterController.text,
                            electricityProvider: selectedProvider.value!,
                            amount: "100.00", // You might want to add an amount field
                          );
                        }));
                  },
                ),
              ]

              // WATER FORM
              else if (selectedBill.value == "water") ...[
                  const Text(
                    "Water Bill Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  _buildField(
                    controller: waterCustomerIdController,
                    label: "Customer ID",
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 20),
                  ReusableButton(
                    text: "Next",
                    onPressed: () {
                      if (waterCustomerIdController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please enter customer ID")),
                        );
                        return;
                      }

                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                            return ElectricityConfirmation(
                              accountName: "Water Customer",
                              meterNumber: waterCustomerIdController.text,
                              electricityProvider: "Water Authority",
                            );
                          }));
                    },
                  ),
                ]

                // OTHERS FORM
                else if (selectedBill.value == "others") ...[
                    const Text(
                      "Other Bill Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    _buildField(
                      controller: othersController,
                      label: "Enter Bill Type",
                    ),
                    const SizedBox(height: 20),
                    ReusableButton(
                      text: "Next",
                      onPressed: () {
                        if (othersController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please enter bill type")),
                          );
                          return;
                        }

                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                              return ElectricityConfirmation(
                                accountName: "Other Bill",
                                meterNumber: "N/A",
                                electricityProvider: othersController.text,
                              );
                            }));
                      },
                    ),
                  ],
            ],
          ),
          ),
        ));
  }

  Widget _buildBillOption({
    required bool value,
    required IconData icon,
    required String label,
    required void Function(bool?) onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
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
            Icon(icon, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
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

  Widget _buildField({
    TextEditingController? controller,
    required String label,
    String? hint,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.blue),
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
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

  Widget _rectangleButton({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
    );
  }
}