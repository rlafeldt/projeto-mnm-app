import 'package:projeto_mnm/models/user.dart';
import 'package:projeto_mnm/screens/admin/mobile_edit_user_screen.dart';
import 'package:projeto_mnm/services/user_repository.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class MobileUserDatabaseScreen extends StatefulWidget {
  const MobileUserDatabaseScreen({super.key});

  @override
  State<MobileUserDatabaseScreen> createState() =>
      _MobileUserDatabaseScreenState();
}

class _MobileUserDatabaseScreenState extends State<MobileUserDatabaseScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserRepository());
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(10),
          child: FutureBuilder<List<UserModel>>(
            future: controller.getAllUser(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                if (snapshot.hasError) {
                  return Center(
                    child: Text(snapshot.error.toString()),
                  );
                } else if (snapshot.hasData) {
                  var userData = snapshot.data as List<UserModel>;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 45.0),
                        child: Align(
                          alignment: Alignment.bottomRight,
                          child: IconButton(
                              onPressed: () {
                                setState(() {});
                              },
                              icon: const Icon(
                                Icons.refresh,
                                color: Colors.black,
                              )),
                        ),
                      ),
                      ListView.builder(
                        physics: const ClampingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: userData.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Dismissible(
                                key: ValueKey(userData[index]),
                                onDismissed: (direction) {
                                  controller.deleteUser(
                                      userData[index], context);
                                },
                                background: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .error
                                        .withOpacity(1),
                                    margin: Theme.of(context).cardTheme.margin,
                                  ),
                                ),
                                child: InkWell(
                                  child: ListTile(
                                    onTap: () {
                                      // Get.offAll(() => const MobileEditUserScreen());
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MobileEditUserScreen(
                                                  user: userData[index]),
                                        ),
                                      );
                                    },
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    iconColor:
                                        Theme.of(context).colorScheme.onPrimary,
                                    tileColor: Theme.of(context)
                                        .colorScheme
                                        .onPrimary
                                        .withOpacity(0.1),
                                    leading: const Icon(Icons.person),
                                    trailing: IconButton(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  MobileEditUserScreen(
                                                      user: snapshot
                                                          .data![index]),
                                            ),
                                          );
                                        },
                                        icon:
                                            const Icon(LineAwesomeIcons.edit)),
                                    title: Text(
                                      "Name: ${userData[index].firstName} ${userData[index].lastName}",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Email: ${userData[index].email}",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                        Text(
                                          "Attendances: ${userData[index].attendances}",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                          );
                        },
                      ),
                    ],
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
