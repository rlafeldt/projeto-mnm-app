import 'package:projeto_mnm/services/db_methods.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:riverpod/riverpod.dart';

final userProvider = Provider<dbMethods>((ref) {
  return dbMethods(
    FirebaseFirestore.instance,
  );
});

final userStreamProvider = StreamProvider((ref) {
  return ref.watch(userProvider).userSnapshot;
});
