import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:projeto_mnm/models/user.dart';

import 'package:flutter/material.dart';

import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class UserDatabaseScreen extends StatelessWidget {
  const UserDatabaseScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10),
          child: StreamBuilder(
            stream: FirebaseFirestore.instance.collection('users').snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                if (snapshot.hasData) {
                  final userData = snapshot.data!.docs
                      .map(
                        (e) => UserModel.fromSnapshot(e),
                      )
                      .toList();
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: snapshot.data!.docs.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          ListTile(
                            iconColor: const Color.fromARGB(255, 33, 243, 215),
                            tileColor: const Color.fromARGB(255, 58, 251, 219)
                                .withOpacity(0.1),
                            leading: const Icon(LineAwesomeIcons.user_1),
                            title: Text(
                                "Name: ${userData[index].firstName} ${userData[index].lastName}"),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Email: ${userData[index].email}"),
                                Text(
                                    "Attendances: ${userData[index].attendances}"),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.refresh,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                } else {
                  return const Text("Something went wrong");
                }
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
