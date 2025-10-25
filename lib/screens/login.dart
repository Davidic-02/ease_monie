import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_event.dart';
import 'package:ease_monie/components/bottom_navbar.dart';
import 'package:ease_monie/components/resuable.dart';
import 'package:ease_monie/screens/home.dart';
import 'package:ease_monie/screens/registration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:ease_monie/data/repos/user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ease_monie/bloc/login/login_bloc.dart';
import 'package:ease_monie/bloc/login/login_state.dart';
import 'package:ease_monie/bloc/login/login_event.dart';

class Login extends HookWidget {
  final UserRepository userRepository;
  const Login({super.key, required this.userRepository});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);
    const fieldBackground = Colors.white54;

    return BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => UserBloc(userRepository)..add(LoadUser()),
                  child: MainScreen(userRepository: userRepository),
              ),
            ));
          }
          if (state is LoginFailure) {
            // Show error message on failure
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
          body: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              // Show loading overlay when processing
              if (state is LoginLoading) {
                return Stack(
                  children: [
                    _buildLoginForm(
                      context,
                      emailController,
                      passwordController,
                      isPasswordVisible,
                    ),
                    const ModalBarrier(color: Colors.black54, dismissible: false),
                    const Center(child: CircularProgressIndicator()),
                  ],
                );
              }

              // Normal form view
              return _buildLoginForm(
                context,
                emailController,
                passwordController,
                isPasswordVisible,
              );
            },
          ),
        ));
  }

  Widget _buildLoginForm(
      BuildContext context,
      TextEditingController emailController,
      TextEditingController passwordController,
      ValueNotifier<bool> isPasswordVisible,
      ) {
    const fieldBackground = Colors.white54;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 250),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Center(
            child: Text(
              'Login to Your Account',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Email field
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: "User ID",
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

          // Password field
          TextField(
            controller: passwordController,
            obscureText: !isPasswordVisible.value,
            decoration: InputDecoration(
              labelText: "Password",
              filled: true,
              fillColor: fieldBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  isPasswordVisible.value
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: Colors.grey[700],
                ),
                onPressed: () {
                  isPasswordVisible.value = !isPasswordVisible.value;
                },
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Login button
          ReusableButton(
            text: 'Login',
            onPressed: () {
              final loginBloc = BlocProvider.of<LoginBloc>(context);
              final email = emailController.text.trim();
              final password = passwordController.text.trim();

              // Basic validation
              if (email.isEmpty || password.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Please fill all fields"),
                  ),
                );
                return;
              }

              // Dispatch event to BLoC
              loginBloc.add(LoginUser(email: email, password: password));
            },
            color: Colors.blue,
            textColor: Colors.white,
          ),
          const SizedBox(height: 15),

          // Forgot password
          GestureDetector(
            onTap: () {
              // TODO: implement password reset navigation
            },
            child: const Text(
              "Forgot Password?",
              style: TextStyle(
                color: Colors.white54,
                fontSize: 14,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          const SizedBox(height: 25),

          // Fingerprint button
          const Icon(Icons.fingerprint, size: 28, color: Colors.white54),
          const SizedBox(height: 10),
          const Text(
            "Use Fingerprint",
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),

          const Spacer(),

          // Footer - Register link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Don't have an account? ",
                style: TextStyle(color: Colors.white54),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Registration(userRepository: userRepository),
                    ),
                  );
                },
                child: const Text(
                  "Register",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}