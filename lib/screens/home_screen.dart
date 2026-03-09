import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'package:projeto_mnm/screens/admin/home_screen_admin.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';

import 'package:projeto_mnm/services/excel_methods.dart';

import 'package:projeto_mnm/widgets/my_box.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:projeto_mnm/services/constants.dart';
import 'package:projeto_mnm/widgets/main_drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final blogUrl = Uri.parse('https://www.maosnamassa.org/blog');
  final projectsUrl = Uri.parse('https://www.maosnamassa.org/sid-e-luciane');
  final currentUser = FirebaseAuth.instance.currentUser!;
  String? attendances;
  final GlobalKey<ScaffoldState> _drawerKey = GlobalKey();
  int activeIndex = 0;
  Stream<DocumentSnapshot>? userStream = FirebaseFirestore.instance
      .collection('users')
      .doc(FirebaseAuth.instance.currentUser!.email)
      .snapshots();
  Stream? picturesStream =
      FirebaseFirestore.instance.collection('pictures').snapshots();

  @override
  void initState() {
    getAttendances();
    super.initState();
    WidgetsFlutterBinding.ensureInitialized()
        .addPostFrameCallback((_) => initPlugin());
    // setupPushNotifiations();
  }

  Future<void> _launchURL(Uri url) async {
    if (await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> setupPushNotifiations() async {
    final fcm = FirebaseMessaging.instance;

    await fcm.requestPermission();

    fcm.subscribeToTopic("all");
    final token = await fcm.getToken();
    // print('token: $token');
  }

  Future<void> initPlugin() async {
    await setupPushNotifiations();

    final TrackingStatus status =
        await AppTrackingTransparency.trackingAuthorizationStatus;
    // setState(() => _authStatus = '$status');
    // If the system can show an authorization request dialog
    if (status == TrackingStatus.notDetermined) {
      // Show a custom explainer dialog before the system dialog
      await showCustomTrackingDialog(context);
      // Wait for dialog popping animation
      await Future.delayed(const Duration(milliseconds: 200));
      // Request system's tracking authorization dialog
      final TrackingStatus status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      // setState(() => _authStatus = '$status');
    }

    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    print("UUID: $uuid");
  }

  Future<void> showCustomTrackingDialog(BuildContext context) async =>
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Dear User'),
          content: const Text(
            'We care about your privacy and data security. Ads may be displayed when acccessing web content. '
            'Can we continue to use your data to tailor ads for you?\n\nYou can change your choice anytime in the app settings. '
            'Third parties may collect data and use a unique identifier on your device to show ads when accessing web content.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Continue'),
            ),
          ],
        ),
      );

  retrievePhotos() async {
    final pictures = await FirebaseFirestore.instance
        .collection('pictures')
        .get()
        .then((snapshot) {
      return snapshot.docs.map((doc) => doc.data()).toList();
    });
    return pictures;
  }

  Future getAttendances() async {
    try {
      final attendance = await UserSheetsApi.getById(currentUser.uid);
      await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.email)
          .update({'attendances': attendance});
      if (mounted) {
        setState(() {
          attendances = attendance;
        });
      }
    } catch (e) {
      Get.closeAllSnackbars();
      Get.snackbar(
          "Error", e.toString() ?? 'Getting Attendances failed - check excel',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.1),
          colorText: Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      key: _drawerKey,
      drawer: const MainDrawer(),
      backgroundColor: themeColor,
      body: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(currentUser.email)
              .snapshots(),
          // stream: userStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                  child: Text('Something went wrong, please try again.'));
            } else if (snapshot.hasData) {
              var data = snapshot.data!.data();
              var userData = data as Map<String, dynamic>;

              if (userData['isAdmin'] == true) {
                return const AdminHomeScreen();
              }
              return Stack(
                children: <Widget>[
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 16),
                      Container(
                        width: width,
                        height: height * 0.23,
                        decoration: BoxDecoration(color: themeColor),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 40,
                                left: 20,
                                right: 20,
                              ),
                              child: InkWell(
                                onTap: () {
                                  _drawerKey.currentState!.openDrawer();
                                },
                                child: const Icon(
                                  Icons.menu,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20,
                                left: 23,
                              ),
                              child: Text(
                                'Welcome, ${userData['firstName']}!',
                                style: const TextStyle(
                                    fontSize: 30,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 24,
                              ),
                              child: Text(
                                'Attendances: ${userData['attendances'] ?? 0}/3',
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Color.fromARGB(232, 255, 255, 255),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: width,
                        height: height * 0.741,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(5, 20, 0, 0),
                                    child: MyBox(
                                      width: 120,
                                      height: 120,
                                      text: "Blog",
                                      // route: () {
                                      //   Navigator.of(context).push(
                                      //       MaterialPageRoute(
                                      //           builder: (context) =>
                                      //               const BlogsScreen()));
                                      // },
                                      route: () async {
                                        await launchUrl(blogUrl);
                                      },
                                      icon: LineAwesomeIcons.blogger,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 20, 5, 0),
                                    child: MyBox(
                                      width: 120,
                                      height: 120,
                                      text: "Projects",
                                      icon: Icons.house_outlined,
                                      route: () async {
                                        await launchUrl(projectsUrl);
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            //TODO: add upcoming events calendar

                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                child: StreamBuilder(
                                    stream: FirebaseFirestore.instance
                                        .collection('pictures')
                                        .snapshots(),
                                    builder: (ctx, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Center(
                                          child: CircularProgressIndicator(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimary,
                                          ),
                                        );
                                      }
                                      if (!snapshot.hasData) {
                                        return const Center(
                                            child: Text("No Pictures found"));
                                      }
                                      if (snapshot.hasError) {
                                        return const Center(
                                          child: Text(
                                              'Something went wrong, try again.'),
                                        );
                                      }
                                      var pictures = snapshot.data!.docs;

                                      return Column(
                                        children: [
                                          const SizedBox(height: 50),
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      8, 0, 0, 8),
                                              child: Text(
                                                "Last trip's pictures:",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                      fontSize: 22,
                                                    ),
                                              ),
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              CarouselSlider.builder(
                                                options: CarouselOptions(
                                                  height: 300,
                                                  enableInfiniteScroll: true,
                                                  enlargeCenterPage: true,
                                                  autoPlay: true,
                                                  autoPlayInterval:
                                                      const Duration(
                                                          seconds: 3),
                                                  enlargeStrategy:
                                                      CenterPageEnlargeStrategy
                                                          .zoom,
                                                ),
                                                itemCount: pictures.length,
                                                itemBuilder: (context, index,
                                                    realIndex) {
                                                  final image = pictures[index]
                                                      .get("url");
                                                  // List<String> images = [
                                                  //   'lib/assets/images/scene_1.png',
                                                  //   'lib/assets/images/scene_2.png',
                                                  //   'lib/assets/images/scene_3.png',
                                                  //   'lib/assets/images/scene_4.png',
                                                  // ];

                                                  return buildImage(
                                                      image, index);
                                                },
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    }),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                  // ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 15,
                      color: Colors.white,
                    ),
                  )
                ],
              );
            } else {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              );
            }
          }),
    );
  }

  Widget buildImage(String image, int index) => Container(
        // color: Colors.grey,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        color: Colors.grey,
        child: GestureDetector(
          onTap: () {
            showImageViewer(context, Image.network(image).image,
                swipeDismissible: true);
          },
          child: Image.network(
            fit: BoxFit.cover,
            image,
          ),
        ),
      );
}
