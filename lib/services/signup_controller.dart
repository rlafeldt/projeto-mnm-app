import 'package:projeto_mnm/models/user.dart';

import 'package:projeto_mnm/services/providers/auth_provider.dart';
import 'package:projeto_mnm/services/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  static SignUpController instance = Get.find();

  final email = TextEditingController();
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final password = TextEditingController();

  final userRepo = Get.put(UserRepository());

  void registerUser(String email, String password, Ref ref,
      BuildContext context, String firstName, String lastName) {
    ref.watch(authProvider).createUserWithEmailAndPassword(
        email, password, firstName, lastName, context);
  }

  Future<void> createUser(UserModel user) async {
    await userRepo.createUser(user);
  }
}
