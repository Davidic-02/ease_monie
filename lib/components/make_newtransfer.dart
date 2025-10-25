import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/confirmation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class MakeNewtransfer extends HookWidget {
  const MakeNewtransfer();
  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final accountController = useTextEditingController();
    final mobileController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildField(controller: nameController, label: "Name"),
        const SizedBox(height: 20),
        _buildField(controller: accountController, label: "Account Number"),
        const SizedBox(height: 20),
        _buildField(controller: mobileController, label: "Receiver Mobile Number"),
        const SizedBox(height: 20),
        TextField(
          controller: passwordController,
          obscureText: !isPasswordVisible.value,
          decoration: InputDecoration(
            labelText: "Password",
            filled: true,
            fillColor: inputFill,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () => isPasswordVisible.value = !isPasswordVisible.value,
            ),
          ),
        ),
        const SizedBox(height: 20),
        ReusableButton(
          text: "Next",
          onPressed: () {

          },
        ),
      ],
    );}

  Widget _buildField({required TextEditingController controller, required String label}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: inputFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }


}
