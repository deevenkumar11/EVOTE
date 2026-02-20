import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get user => _auth.currentUser;

  Future<String?> signup(
      String email, String password, String role) async {
    try {
      UserCredential result =
          await _auth.createUserWithEmailAndPassword(
              email: email, password: password);

      await _firestore.collection("users").doc(result.user!.uid).set({
        "email": email,
        "role": role,
        "hasVoted": false,
      });

      notifyListeners();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      notifyListeners();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    notifyListeners();
  }

  Future<DocumentSnapshot> getUserData() async {
    return await _firestore.collection("users").doc(user!.uid).get();
  }
} 