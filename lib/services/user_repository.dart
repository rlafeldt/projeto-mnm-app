import 'package:firebase_auth/firebase_auth.dart';
import 'package:projeto_mnm/models/user.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:get/get.dart';

import 'package:flutter/material.dart';

import 'package:projeto_mnm/screens/auth/signup_screen.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  createUser(UserModel user) async {
    await _db
        .collection("users")
        .doc(user.email)
        .set(user.toJson())
        .whenComplete(() {
      Get.closeAllSnackbars();
      Get.snackbar("Success", "Your account has been created",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    }).catchError((error, stackTrace) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Something went wrong. Try again.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
      // print(error.toString());
    });
  }

  Future<UserModel> getUserDetails(String email) async {
    final snapshot =
        await _db.collection("users").where("email", isEqualTo: email).get();

    final userData = snapshot.docs
        .map(
          (e) => UserModel.fromSnapshot(e),
        )
        .single;
    return userData;
  }

  Future<List<UserModel>> getAllUser() async {
    final snapshot = await _db.collection("users").get();

    final userData = snapshot.docs
        .map(
          (e) => UserModel.fromSnapshot(e),
        )
        .toList();
    return userData;
  }

  Future<void> updateUserRecord(UserModel user) async {
    if (user.email == "contato@maosnamassa.org") {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "You cannot edit an admin",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
      return;
    }

    await _db
        .collection("users")
        .doc(user.email)
        .update(user.toJson())
        .whenComplete(() {
      Get.closeAllSnackbars();
      Get.snackbar("Success", "Your account has been updated",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    }).catchError((error, stackTrace) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Something went wrong. Try again.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
      // print(error.toString());
    });
  }

  Future<void> confirmDeleteAccount(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete your Account?'),
          content: const Text(
              '''Your account and data will be permanently deleted from our servers.

Confirm delete?'''),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text(
                'Delete',
              ),
              onPressed: () async {
                Navigator.of(context).pop();
                await deleteAccount(context);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteAccount(BuildContext context) async {
    try {
      var loggedUser = FirebaseAuth.instance.currentUser!;
      Navigator.of(context).pop();
      Get.offAll(() => const SignUpScreen());
      await _db.collection("users").doc(loggedUser.email).delete();
      await loggedUser.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == "requires-recent-login") {
        await _reauthenticateAndDelete(context);
      } else {
        // Handle other Firebase exceptions
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> _reauthenticateAndDelete(BuildContext context) async {
    var firebaseAuth = FirebaseAuth.instance;
    try {
      var providerData = firebaseAuth.currentUser?.providerData.first;

      if (AppleAuthProvider().providerId == providerData!.providerId) {
        await firebaseAuth.currentUser!
            .reauthenticateWithProvider(AppleAuthProvider());
      } else if (GoogleAuthProvider().providerId == providerData.providerId) {
        await firebaseAuth.currentUser!
            .reauthenticateWithProvider(GoogleAuthProvider());
      }

      var loggedUser = FirebaseAuth.instance.currentUser!;
      Navigator.of(context).pop();
      Get.offAll(() => const SignUpScreen());
      await _db.collection("users").doc(loggedUser.email).delete();
      await firebaseAuth.currentUser?.delete();
    } catch (e) {
      print(e.toString());
    }
  }

  //! deleting and restoring users will only delete them from firestore, not firebase auth.
  //! To delete and restore in firebase auth I have to use cloud functions for which I must pay.

  Future<void> deleteUser(UserModel user, BuildContext context) async {
    // admin.auth().deleteUser

    if (user.email == "contato@maosnamassa.org") {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "You cannot delete an admin",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
      return;
    } else {
      await _db.collection("users").doc(user.email).delete().whenComplete(() {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 5),
            content: const Text(
              "User deleted from Firestore but not Firebase Auth - call support",
              style: TextStyle(color: Colors.black),
            ),
            backgroundColor:
                Theme.of(context).colorScheme.background.withOpacity(0.7),
            action: SnackBarAction(
              backgroundColor:
                  Theme.of(context).colorScheme.background.withOpacity(0.9),
              label: "Undo",
              textColor: Colors.black,
              onPressed: () {
                restoreUser(user);
              },
            ),
          ),
        );
      }).catchError((error, stackTrace) {
        Get.closeAllSnackbars();
        Get.snackbar("Error", "Something went wrong. Try again.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red.withOpacity(0.2),
            colorText: Colors.red);
        // print("DELETE USER ERROR: {error.toString()}");
      });
    }
  }

  restoreUser(UserModel user) async {
    await _db
        .collection("users")
        .doc(user.email)
        .set(user.toJson())
        .whenComplete(() {
      Get.closeAllSnackbars();
      Get.snackbar("Success", "User Restored",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.2),
          colorText: Colors.green);
    }).catchError((error, stackTrace) {
      Get.closeAllSnackbars();
      Get.snackbar("Error", "Something went wrong. Try again.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.2),
          colorText: Colors.red);
      // print(error.toString());
    });
  }
}
