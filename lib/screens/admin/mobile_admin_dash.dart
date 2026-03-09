// import 'package:app_cs/services/auth/auth_repository.dart';

// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:projeto_mnm/screens/admin/excel_screen.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:webview_flutter/webview_flutter.dart';

class MobileAdminDash extends StatefulWidget {
  const MobileAdminDash({super.key});

  @override
  State<MobileAdminDash> createState() => _MobileAdminDashState();
}

class _MobileAdminDashState extends State<MobileAdminDash> {
  final url =
      'https://docs.google.com/spreadsheets/d/18qCT4q2uCRHgKrBXevKf43-6EKYOO0GnECZnaSO-jis/edit#gid=1358740343';

  var _isLoading = false;

  var intValue = Random().nextInt(10000);

  void setupPushNotifiations() async {
    final fcm = FirebaseMessaging.instance;

    await fcm.requestPermission();

    fcm.subscribeToTopic("all");
    final token = await fcm.getToken();
    // print('token: $token');
  }

  void _sendNotifications() async {
    setState(() {
      _isLoading = true;
    });

    @override
    void initState() {
      super.initState();
      setupPushNotifiations();
    }

    try {
      await FirebaseFirestore.instance
          .collection("spaces")
          .doc("ALYiESuiiFvuITkUXunI")
          .update({
        'spaces': intValue,
      }).whenComplete(() {
        Get.closeAllSnackbars();
        Get.snackbar("Success", "Notification sent!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.2),
            colorText: Colors.green);
      });
    } catch (error) {
      Get.closeAllSnackbars();
      Get.snackbar("Failure", "An error has occurred.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.2),
          colorText: Colors.red);

      setState(() {
        _isLoading = false;
      });
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary.withOpacity(0.3),
                    Theme.of(context).colorScheme.background,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              padding: const EdgeInsets.fromLTRB(0, 75, 20, 40),
              alignment: Alignment.centerLeft,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Welcome, Admin!",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                    child: Text(
                      "What would you like to do?",
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: Colors.black,
                            fontSize: 18,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ClipRRect(
          //   borderRadius: const BorderRadius.only(
          //     bottomLeft: Radius.circular(20),
          //     bottomRight: Radius.circular(20),
          //   ),
          //   child: Container(
          //     decoration: BoxDecoration(
          //       gradient: LinearGradient(
          //         colors: [
          //           Theme.of(context).colorScheme.primary.withOpacity(0.1),
          //           Theme.of(context).colorScheme.background,
          //         ],
          //         begin: Alignment.topCenter,
          //         end: Alignment.bottomCenter,
          //       ),
          //     ),
          //     width: double.infinity,
          //     // color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          //     padding: const EdgeInsets.fromLTRB(20, 5, 20, 12),
          //     alignment: Alignment.center,
          //     child: Align(
          //       alignment: Alignment.centerLeft,
          //       child: Text(
          //         "What would you like to do?",
          //         style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          //               color: Colors.black,
          //               fontSize: 18,
          //             ),
          //       ),
          //     ),
          //   ),
          // ),

          Column(
            children: [
              Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Text(
                      "Attendances Excel:",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge!
                          .copyWith(fontSize: 18),
                    ),
                  )),
              GestureDetector(
                onDoubleTap: () {
                  Get.to(() => const ExcelScreen(),
                      transition: Transition.zoom,
                      duration: const Duration(milliseconds: 150));
                },
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 7, 10, 0),
                  height: 350,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  alignment: Alignment.center,
                  color: Colors.transparent,
                  child: WebViewWidget(
                    controller: WebViewController()
                      ..setJavaScriptMode(JavaScriptMode.unrestricted)
                      // ..setBackgroundColor(const Color(0x00000000))
                      ..setNavigationDelegate(
                        NavigationDelegate(
                          onProgress: (int progress) {
                            double val = progress / 100;
                            CircularProgressIndicator(
                              color: Theme.of(context).colorScheme.onPrimary,
                              value: val,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Theme.of(context).colorScheme.onPrimary),
                            );
                          },
                          onWebResourceError: (WebResourceError error) {
                            // print(error);
                          },
                        ),
                      )
                      ..loadRequest(Uri.parse(url)),
                  ),
                  // child: WebViewerWidget(url: URLRequest(url: url)),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: IconButton(
                    onPressed: () {
                      Get.to(() => const ExcelScreen(),
                          transition: Transition.zoom,
                          duration: const Duration(milliseconds: 150));
                    },
                    icon: const Icon(
                      Icons.expand,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          if (_isLoading)
            CircularProgressIndicator(
              color: Theme.of(context).colorScheme.onPrimary,
            ),

          if (!_isLoading)
            Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.85,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    foregroundColor: Theme.of(context).colorScheme.onSecondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                  ),
                  onPressed: _sendNotifications,
                  child: Text(
                    "Notify empty trip spaces",
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 20,
                          color: const Color.fromARGB(255, 216, 216, 216),
                        ),
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
