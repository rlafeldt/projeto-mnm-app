import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'package:flutter/material.dart';
import 'package:projeto_mnm/screens/events_screen.dart';

import 'package:projeto_mnm/services/constants.dart';

import 'package:projeto_mnm/screens/home_screen.dart';
import 'package:projeto_mnm/screens/trips_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_mnm/services/providers/auth_provider.dart';
import 'package:projeto_mnm/services/user_repository.dart';

class MainDrawer extends ConsumerStatefulWidget {
  const MainDrawer({super.key});

  @override
  ConsumerState<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends ConsumerState<MainDrawer> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserRepository());
    return Drawer(
      backgroundColor: Colors.grey[300],
      elevation: 0,
      child: Column(
        children: [
          DrawerHeader(
            child: Image.asset(
              '/Users/raphaellafeldt/VScodeprojects/projeto_mnm/lib/assets/images/mnm_logo.png',
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              leading: const Icon(LineAwesomeIcons.home),
              title: Text(
                'D A S H B O A R D',
                style: drawerTextColor,
              ),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => const HomeScreen()));
              },
            ),
          ),
          // Padding(
          //   padding: tilePadding,
          //   child: ListTile(
          //     leading: const Icon(LineAwesomeIcons.calendar),
          //     title: Text(
          //       'C A L E N D A R',
          //       style: drawerTextColor,
          //     ),
          //     onTap: () {
          //       Navigator.of(context).pop();
          //       Navigator.of(context).push(MaterialPageRoute(
          //           builder: (context) => const CalendarScreen()));
          //     },
          //   ),
          // ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              leading: const Icon(LineAwesomeIcons.map_marker),
              title: Text(
                'T R I P S',
                style: drawerTextColor,
              ),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const TripsScreen()));
                // Get.to(() => const TripsScreen());
              },
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              leading: const Icon(LineAwesomeIcons.calendar_plus),
              title: Text(
                'E V E N T S',
                style: drawerTextColor,
              ),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const EventsScreen()));
                // Get.to(() => const EventsScreen());
              },
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding:
                    const EdgeInsets.only(top: 8, bottom: 0, right: 8, left: 8),
                child: ListTile(
                  leading: const Icon(Icons.logout_rounded),
                  title: Text(
                    'L O G O U T',
                    style: drawerTextColor,
                  ),
                  onTap: () async {
                    await ref.watch(authProvider).signOut(context);
                  },
                ),
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(top: 8, bottom: 0, right: 8, left: 8),
            child: ListTile(
              leading: const Icon(Icons.delete_forever_rounded),
              title: Text(
                'D E L E T E  A C C O U N T',
                style: drawerTextColor,
              ),
              onTap: () async {
                await controller.confirmDeleteAccount(context);
              },
            ),
          ),
          const Divider(
            color: Colors.grey,
            thickness: 0.5,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(30, 5, 0, 10),
              child: Text(
                "By Raphael Lafeldt",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontSize: 14),
              ),
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
