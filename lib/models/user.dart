import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String firstName;
  final String lastName;
  final String attendances;
  final bool isAdmin;

  UserModel({
    required this.uid,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.attendances,
    required this.isAdmin,
  });

  // Convert Firestore document to UserModel
  factory UserModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: data['uid'],
      email: data['email'],
      firstName: data['firstName'],
      lastName: data['lastName'],
      attendances: data['attendances'],
      isAdmin: data['isAdmin'],
    );
  }

  // Convert UserModel to JSON (useful for Firestore operations)
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'attendances': attendances,
      'isAdmin': false,
    };
  }

  factory UserModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;
    return UserModel(
      uid: data['uid'],
      email: data['email'],
      firstName: data['firstName'],
      lastName: data['lastName'],
      attendances: data['attendances'] ?? "0",
      isAdmin: data['isAdmin'],
    );
  }

  UserModel.fromMap(Map<String, dynamic> map)
      : uid = map['uid'],
        email = map['email'],
        firstName = map['firstName'],
        lastName = map['lastName'],
        isAdmin = map['isAdmin'],
        attendances = map['attendances'];

  static UserModel fromJson(Map<String, dynamic> json) => UserModel(
        uid: json[UserFields.uid],
        email: "user1",
        firstName: "User",
        lastName: "1",
        isAdmin: false,
        attendances: jsonDecode(json[UserFields.attendances]),
      );
}

class UserFields {
  static const String uid = 'uid';
  static const String name = 'ms';
  static const String attendances = 'Idas';

  static String getFirstName(String name) {
    return name.split(' ')[0];
  }

  static String getLastName(String name) {
    return name.split(' ')[1];
  }

  static List<String> getFields() => [name, attendances];
}
