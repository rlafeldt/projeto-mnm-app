import 'package:projeto_mnm/screens/auth/login_screen.dart';
import 'package:projeto_mnm/services/signup_email_password_failure.dart';
import 'package:flutter/material.dart';
import 'package:projeto_mnm/screens/home_screen.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AuthMethods {
  const AuthMethods(this._auth);

  final FirebaseAuth _auth;

  Stream<User?> get authStateChange => _auth.idTokenChanges();

  String fetchUserId() {
    isLoggedIn();
    return _auth.currentUser!.uid;
  }

  bool isLoggedIn() {
    if (_auth.currentUser == null) {
      return false;
    }
    return true;
  }

  Future<User> signInWithEmailAndPassword(
      String email, String password, BuildContext context) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      final User firebaseUser = result.user!;
      Get.offAll(() => const HomeScreen());
      return firebaseUser;
    } on FirebaseAuthException catch (error) {
      final ex = SignUpWithEmailPasswordFailure.code(error.code);
      Get.closeAllSnackbars();
      Get.snackbar("Error",
          error.message == null ? "${error.message}" : 'Authentication failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);

      // print("FIREBASE AUTH EXCEPTION - ${ex.message}");
      throw ex;
    } catch (_) {
      const ex = SignUpWithEmailPasswordFailure();
      // print("FIREBASE AUTH EXCEPTINO - ${ex.message}");
      throw ex;
    }
  }

  Future<User> createUserWithEmailAndPassword(String email, String password,
      String firstName, String lastName, BuildContext context) async {
    try {
      final UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      final User user = userCredential.user!;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(email.toLowerCase())
          .set({
        'uid': user.uid,
        'email': email.toLowerCase(),
        'firstName': firstName,
        'lastName': lastName,
        'attendances': 0,
        'isAdmin': false,
      }).whenComplete(() {
        Get.closeAllSnackbars();
        Get.snackbar("Your account has been created",
            "Contact leaders for attendance approval",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.1),
            colorText: Colors.green);
      });
      // Navigator.of(context).popUntil((route) => route.isFirst);
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => const HomeScreen(),
      //   ),
      // );
      Get.offAll(() => const HomeScreen());
      return user;
    } on FirebaseAuthException catch (error) {
      final ex = SignUpWithEmailPasswordFailure.code(error.code);
      Get.closeAllSnackbars();
      Get.snackbar("Error",
          error.message == null ? "${error.message}" : 'Authentication failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);

      // print("FIREBASE AUTH EXCEPTION - ${ex.message}");
      throw ex;
    } catch (_) {
      const ex = SignUpWithEmailPasswordFailure();
      // print("FIREBASE AUTH EXCEPTINO - ${ex.message}");
      throw ex;
    }
  }

  Future<void> resetPassword(BuildContext context, String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
      Get.closeAllSnackbars();
      Get.snackbar("Success", "Check your email to reset your password,",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: const Text(
      //       'Check your email to reset your password.',
      //       style: TextStyle(color: Colors.black),
      //     ),
      //     backgroundColor: Colors.green.withOpacity(0.1),
      //   ),
      // );
      Navigator.of(context).popUntil((route) => route.isFirst);
    } on FirebaseAuthException catch (error) {
      Get.closeAllSnackbars();
      Get.snackbar("Error",
          error.message == null ? "${error.message}" : 'Password reset failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
      // ScaffoldMessenger.of(context).clearSnackBars();
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(
      //     content: Text(error.message ?? 'Password reset failed.'),
      //   ),
      // );
    }
  }

  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
      Get.offAll(() => const LoginScreen());
    } on FirebaseAuthException catch (error) {
      final ex = SignUpWithEmailPasswordFailure.code(error.code);
      Get.closeAllSnackbars();
      Get.snackbar("Error", error.message != null ? "$ex" : 'Signout failed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
    } catch (e) {
      const ex = SignUpWithEmailPasswordFailure();
      // print("FIREBASE AUTH EXCEPTION - ${ex.message}");
      throw ex;
    }
  }
}
