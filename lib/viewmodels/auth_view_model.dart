import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthViewModel extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _email = '';
  String _password = '';
  String _confirmPassword = '';
  bool _isLoading = false;

  String get email => _email;
  String get password => _password;
  bool get isLoading => _isLoading;

  void setEmail(String value) => _email = value.trim();
  void setPassword(String value) => _password = value.trim();
  void setConfirmPassword(String value) => _confirmPassword = value.trim();

  // --- Validation ---
  bool _validateCredentials({bool isSignUp = false}) {
    if (_email.isEmpty ||
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(_email)) {
      debugPrint("❌ Invalid email format");
      return false;
    }
    if (_password.length < 6) {
      debugPrint("❌ Password must be at least 6 characters");
      return false;
    }
    if (isSignUp && _password != _confirmPassword) {
      debugPrint("❌ Passwords do not match");
      return false;
    }
    return true;
  }

  // --- Register ---
  Future<void> register() async {
    if (!_validateCredentials(isSignUp: true)) return;

    _setLoading(true);
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: _email,
        password: _password,
      );

      await _firestore.collection('users').doc(userCred.user!.uid).set({
        'email': _email,
        'createdAt': DateTime.now(),
      });

      debugPrint("✅ Registered user: ${userCred.user!.email}");
    } on FirebaseAuthException catch (e) {
      debugPrint("❌ Registration error: ${e.message}");
    } finally {
      _setLoading(false);
    }
  }

  // --- Login ---
  Future<void> login() async {
    if (!_validateCredentials()) return;

    _setLoading(true);
    try {
      await _auth.signInWithEmailAndPassword(
        email: _email,
        password: _password,
      );
      debugPrint("✅ Logged in as $_email");
    } on FirebaseAuthException catch (e) {
      debugPrint("❌ Login error: ${e.message}");
    } finally {
      _setLoading(false);
    }
  }

  // --- Forgot password ---
  void forgotPassword() async {
    if (_email.isNotEmpty) {
      await _auth.sendPasswordResetEmail(email: _email);
      debugPrint("🔑 Reset email sent to $_email");
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
