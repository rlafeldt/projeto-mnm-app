import 'package:flutter/material.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

class dbMethods with ChangeNotifier {
  dbMethods(this._firestore);

  final FirebaseFirestore _firestore;

  Stream get userSnapshot => _firestore.collection('users').snapshots();

//   Future<String> getUserdata(String uid) async {
//     final user = FirebaseFirestore.instance
//         .collection('users')
//         .where('uid', isEqualTo: uid)
//         .get()
//         .then((querySnapshot) {
//       UserModel.fromDocument(querySnapshot.docs.first);
//     });

//     return user;
//   }
}
