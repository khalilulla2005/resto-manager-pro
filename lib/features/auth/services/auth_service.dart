import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? currentUser;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      currentUser = user;
      notifyListeners();
    });
  }

  Future<String?> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      currentUser = credential.user;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    currentUser = null;
    notifyListeners();
  }

  Future<User?> signInWithGoogle() async {
    // Google Sign-In implementation
    // Requires google_sign_in package
    return null;
  }

  Future<void> createUser({
    required String email,
    required String name,
    required String role,
    required String restaurantId,
  }) async {
    final userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: 'default123',
    );

    await _firestore.collection('users').doc(userCred.user!.uid).set({
      'email': email,
      'name': name,
      'role': role,
      'restaurantId': restaurantId,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

final authServiceProvider = ChangeNotifierProvider<AuthService>((ref) {
  return AuthService();
});