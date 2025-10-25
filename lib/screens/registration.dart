import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/fingerprint.dart';
import 'package:ease_monie/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:local_auth/local_auth.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ease_monie/bloc/registration/registration_bloc.dart';
import 'package:ease_monie/bloc/registration/registration_state.dart';
import 'package:ease_monie/bloc/registration/registration_event.dart';

class Registration extends HookWidget {
  final UserRepository userRepository;
  const Registration({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final mobileController = useTextEditingController();
    final cnicController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);
    final isChecked = useState(false);
    final LocalAuthentication auth = LocalAuthentication();
    final pinController = useTextEditingController();
    const fieldBackground = Colors.white54;

    return BlocProvider(
      create: (context) => RegistrationBloc(userRepository: userRepository),
      child: BlocListener<RegistrationBloc, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) =>  Login(userRepository: userRepository)),
            );
          }
          if (state is RegistrationFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF23303B),
          body: BlocBuilder<RegistrationBloc, RegistrationState>(
            builder: (context, state) {
              // Show loading overlay when processing
              if (state is RegistrationLoading) {
                return Stack(
                  children: [
                    _buildRegistrationForm(
                      context,
                      nameController,
                      emailController,
                      mobileController,
                      cnicController,
                      passwordController,
                      pinController,
                      isPasswordVisible,
                      isChecked,
                      auth,
                    ),
                    const ModalBarrier(color: Colors.black54, dismissible: false),
                    const Center(child: CircularProgressIndicator()),
                  ],
                );
              }
              return _buildRegistrationForm(
                context,
                nameController,
                emailController,
                mobileController,
                cnicController,
                passwordController,
                pinController,
                isPasswordVisible,
                isChecked,
                auth,
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildRegistrationForm(
      BuildContext context,
      TextEditingController nameController,
      TextEditingController emailController,
      TextEditingController mobileController,
      TextEditingController cnicController,
      TextEditingController passwordController,
      TextEditingController pinController,
      ValueNotifier<bool> isPasswordVisible,
      ValueNotifier<bool> isChecked,
      LocalAuthentication auth,
      ) {
    const fieldBackground = Colors.white54;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 200),
            GestureDetector(
              child: const Icon(Icons.arrow_back, color: Colors.white54),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Center(
              child: Text(
                'Create Your Account',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                filled: true,
                fillColor: fieldBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                filled: true,
                fillColor: fieldBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Mobile Number",
                filled: true,
                fillColor: fieldBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: cnicController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "CNIC",
                hintText: "XXXXX-XXXXXXX-X",
                filled: true,
                fillColor: fieldBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 20),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true, // hide the digits
              decoration: InputDecoration(
                labelText: "PIN",
                hintText: "Enter 4-digit PIN",
                filled: true,
                fillColor: fieldBackground,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible.value,
                    decoration: InputDecoration(
                      fillColor: fieldBackground,
                      labelText: "Password",
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          isPasswordVisible.value ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey[700],
                        ),
                        onPressed: () {
                          isPasswordVisible.value = !isPasswordVisible.value;
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.fingerprint, color: Colors.white, size: 32),
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Fingerprint()),
                      );
                      if (result == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Fingerprint enabled!")),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Fingerprint not enabled")),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: isChecked.value,
                  activeColor: Colors.blue,
                  checkColor: Colors.white,
                  onChanged: (bool? newValue) {
                    isChecked.value = newValue ?? false;
                  },
                ),
                const Text(
                  "I agree with ",
                  style: TextStyle(color: Colors.white),
                ),
                GestureDetector(
                  onTap: () {
                    debugPrint("Terms & Conditions tapped");
                  },
                  child: const Text(
                    "Terms & Conditions",
                    style: TextStyle(
                      color: Colors.lightBlueAccent,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ReusableButton(
              text: 'Register',
              onPressed: () {
                final registrationBloc = BlocProvider.of<RegistrationBloc>(context);
                final pin = pinController.text.trim();
                final email = emailController.text.trim();
                final password = passwordController.text.trim();
                final name = nameController.text.trim();
                final mobile = mobileController.text.trim();
                final cnic = cnicController.text.trim();
                // Form validation
                if (name.isEmpty || email.isEmpty || mobile.isEmpty || cnic.isEmpty || password.isEmpty || !isChecked.value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all fields and check the box."),
                    ),
                  );
                  return;
                }

                final cnicPattern = RegExp(r'^\d{5}-\d{7}-\d{1}$');
                if (!cnicPattern.hasMatch(cnic)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Enter valid CNIC (XXXXX-XXXXXXX-X).")),
                  );
                  return;
                }

                // Dispatch event to BLoC
                registrationBloc.add(
                  RegisterUser(
                    name: name,
                    email: email,
                    mobile: mobile,
                    cnic: cnic,
                    password: password,
                    pin:pin
                  ),
                );
              },
              color: Colors.blue,
              textColor: Colors.white54,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account? ",
                  style: TextStyle(color: Colors.white70),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) =>  Login(userRepository: userRepository)),
                    );
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}