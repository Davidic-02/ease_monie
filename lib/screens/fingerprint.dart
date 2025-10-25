import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:local_auth/local_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class Fingerprint extends HookWidget {
  const Fingerprint({super.key});

  @override
  Widget build(BuildContext context) {
    final LocalAuthentication auth = LocalAuthentication();
    final isScanning = useState(false);
    Future<void> _authenticate() async {
      try {
        isScanning.value = true;

        final bool didAuthenticate = await auth.authenticate(
          localizedReason: 'Scan your fingerprint to continue',
          options: const AuthenticationOptions(
            biometricOnly: true,
            stickyAuth: true,
          ),
        );
        isScanning.value = false;

        if (didAuthenticate) {
          print("✅ Authenticated successfully");
          final user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            await FirebaseFirestore.instance
                .collection('users')
                .doc(user.uid)
                .update({
              'fingerprintEnabled': true,
            });
          }


          Navigator.pop(context, true); // ⬅️ Return to Registration
        } else {
          print("❌ Authentication failed");
        }
      } catch (e) {
        print("⚠️ Error: $e");
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFF23303B),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 100),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.stretch, // 👈 full width
          children: [
            if (isScanning.value) ...[
              Text(
                'Scanning...',
                textAlign: TextAlign.center, // 👈 center lines
                style: const TextStyle(color: Colors.white54, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Center(child: CircularProgressIndicator(color: Colors.white54, strokeWidth: 4)),
              const SizedBox(height: 10),
              Text(
                'Once your scanning is complete, you will\nbe able sign in by using fingerprint',
                textAlign: TextAlign.center, // 👈 center lines
                style: const TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ] else ...[
              Text(
                'Fingerprint',
                textAlign: TextAlign.center, // 👈 center lines
                style: const TextStyle(color: Colors.white54, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Place your finger on the fingerprint\nsensor until scanning becomes complete',
                textAlign: TextAlign.center, // 👈 center lines
                style: TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
            const SizedBox(height: 500),
            Center(
              child: IconButton(
                icon: const Icon(Icons.fingerprint, color: Colors.white, size: 50),
                onPressed: _authenticate,
              ),
            ),
          ],
        ),
      ),
    );

  }
}
