import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ease_monie/data/models/user_model.dart';
import 'dart:convert'; // for utf8.encode
import 'package:crypto/crypto.dart'; // for sha256
// adjust path if needed

class UserRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance; // Auth service
  final FirebaseFirestore _firestore = FirebaseFirestore.instance; // Database

  Future<void> registerUser({
    required String name,
    required String email,
    required String mobile,
    required String cnic,
    required String password,
    required String pin
  }) async {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final pinHash = sha256.convert(utf8.encode(pin)).toString();

    await _firestore.collection("users").doc(userCredential.user!.uid).set({
      "name": name,
      "email": email,
      "mobile": mobile,
      "cnic": cnic,
      "pin": pinHash,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  Future<void> loginUser({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserModel?> getCurrentUser() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();
    if (doc.exists) {
      return UserModel.fromMap(doc.data()!, doc.id);
    }
    return null;
  }
}
Future<bool> verifyPin(String enteredPin)async{
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return false;
  final doc = await FirebaseFirestore.instance
      .collection("users")
      .doc(uid)
      .get();
  if (!doc.exists) return false;

  final data = doc.data();
  if (data == null || !data.containsKey("pin")) return false;
  final storedHash = data["pin"];
  final enteredHash = sha256.convert(utf8.encode(enteredPin)).toString();
  return enteredHash == storedHash;
}
