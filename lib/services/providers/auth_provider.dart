import 'package:firebase_auth/firebase_auth.dart';
import 'package:projeto_mnm/services/auth_methods.dart';
import 'package:riverpod/riverpod.dart';

final authProvider = Provider<AuthMethods>((ref) {
  return AuthMethods(
    FirebaseAuth.instance,
  );
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authProvider).authStateChange;
});
