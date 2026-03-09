import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:projeto_mnm/screens/admin/admin_dash.dart';
import 'package:projeto_mnm/screens/admin/admin_events_screen.dart';
import 'package:projeto_mnm/screens/admin/admin_trips_screen.dart';
import 'package:projeto_mnm/screens/admin/mobile_admin_dash.dart';
import 'package:projeto_mnm/screens/admin/mobile_user_database_screen.dart';
import 'package:projeto_mnm/screens/admin/user_database_screen.dart';
import 'package:projeto_mnm/services/providers/auth_provider.dart';
import 'package:projeto_mnm/services/responsive.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:google_nav_bar/google_nav_bar.dart';

class AdminHomeScreen extends ConsumerStatefulWidget {
  const AdminHomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends ConsumerState<AdminHomeScreen> {
  int selectedPageIndex = 0;
  List<Widget>? pages;

  @override
  void initState() {
    pages = [
      const AdminDash(),
      const UserDatabaseScreen(),
      const CircularProgressIndicator(),
    ];
    super.initState();
  }

  Widget _createBottomNavigationBar() {
    return NavigationRail(
      extended: isExpanded,
      backgroundColor: Colors.deepPurple.shade400,
      unselectedIconTheme: const IconThemeData(color: Colors.white, opacity: 1),
      unselectedLabelTextStyle:
          Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white),
      selectedIconTheme: IconThemeData(color: Colors.deepPurple.shade900),
      selectedIndex: selectedPageIndex,
      onDestinationSelected: (index) {
        _selectPage(index);
        if (index == 0) {
          MaterialPageRoute(
            builder: (context) => const AdminDash(),
          );
        }
        if (index == 1) {
          MaterialPageRoute(
            builder: (context) => const UserDatabaseScreen(),
          );
        }
        if (index == 2) {
          MaterialPageRoute(
            builder: (context) => const AdminTripsScreen(),
          );
        }
        if (index == 3) {
          MaterialPageRoute(
            builder: (context) => const AdminEventsScreen(),
          );
        }

        if (index == 4) {
          MaterialPageRoute(
              builder: (context) => const Align(
                  alignment: Alignment.center,
                  child: CircularProgressIndicator()));

          ref.watch(authProvider).signOut(context);
        }
      },
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.home),
          label: Text("Home"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.person),
          label: Text("Members"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.article),
          label: Text("Trips"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.monetization_on_outlined),
          label: Text("Events"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.logout),
          label: Text("Logout"),
        ),
      ],
    );
  }

  void _selectPage(index) {
    setState(() {
      selectedPageIndex = index;
    });
  }

  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Responsive(
        mobile: const MobileAdminHomeScreen(),
        // desktop: pages![selectedPageIndex],
        desktop: const MobileAdminHomeScreen(),
      ),
    );
  }
}

class MobileAdminHomeScreen extends ConsumerStatefulWidget {
  const MobileAdminHomeScreen({super.key});

  @override
  ConsumerState<MobileAdminHomeScreen> createState() =>
      _MobileAdminHomeScreenState();
}

class _MobileAdminHomeScreenState extends ConsumerState<MobileAdminHomeScreen> {
  int selectedPageIndex = 0;
  List<Widget>? pages;

  @override
  void initState() {
    pages = [
      const MobileAdminDash(),
      const MobileUserDatabaseScreen(),
      const AdminTripsScreen(),
      const AdminEventsScreen(),
      const CircularProgressIndicator(),
    ];
    super.initState();
  }

  void _selectPage(index) {
    setState(() {
      selectedPageIndex = index;
    });
  }

  Widget _createBottomNavigationBar() {
    return Container(
      color: Theme.of(context).colorScheme.secondary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: GNav(
          curve: Curves.easeIn,
          color: Colors.white,
          backgroundColor: Theme.of(context).colorScheme.secondary,
          activeColor: Theme.of(context).colorScheme.secondary,
          tabBackgroundColor: Theme.of(context).colorScheme.background,
          iconSize: 25,
          padding: const EdgeInsets.all(15),
          gap: 8,
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Home',
            ),
            GButton(
              icon: LineAwesomeIcons.user_1,
              text: 'Users',
            ),
            GButton(
              icon: LineAwesomeIcons.car,
              text: 'Trips',
            ),
            GButton(
              icon: LineAwesomeIcons.calendar,
              text: 'Events',
            ),
            GButton(
              icon: Icons.logout,
              text: 'Logout',
            ),
          ],
          selectedIndex: selectedPageIndex,
          onTabChange: (index) async {
            _selectPage(index);
            if (index == 4) {
              await ref.watch(authProvider).signOut(context);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      bottomNavigationBar: _createBottomNavigationBar(),
      body: pages![selectedPageIndex],
    );
  }
}
