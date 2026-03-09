import 'package:projeto_mnm/screens/admin/home_screen_admin.dart';
import 'package:projeto_mnm/services/excel_methods.dart';
import 'package:flutter/material.dart';

import 'package:projeto_mnm/screens/home_screen.dart';
import 'package:projeto_mnm/screens/auth/login_screen.dart';
import 'package:projeto_mnm/screens/splash.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 150, 215, 199),
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await UserSheetsApi.init();
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
  // FirebaseAuth.instance.currentUser!.reload();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 100),
      title: 'Projeto Maos na Massa',
      theme: ThemeData().copyWith(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 150, 215, 199),
          onPrimary: const Color.fromARGB(255, 83, 130, 118),
          primary: const Color.fromARGB(255, 64, 123, 119),
          background: const Color.fromARGB(255, 242, 254, 253),
          secondary: const Color.fromARGB(255, 67, 72, 67),
        ),
        textTheme: ThemeData().textTheme.copyWith(
              bodyMedium: TextStyle(
                fontWeight: FontWeight.normal,
                color: const Color.fromARGB(255, 103, 103, 103),
                fontSize: 16,
                fontFamily: GoogleFonts.lato().fontFamily,
              ),
              labelLarge: TextStyle(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 103, 103, 103),
                fontSize: 18,
                fontFamily: GoogleFonts.lato().fontFamily,
              ),
              labelSmall: TextStyle(
                fontWeight: FontWeight.normal,
                color: const Color.fromARGB(255, 103, 103, 103),
                fontSize: 13,
                fontFamily: GoogleFonts.lato().fontFamily,
                letterSpacing: 0.2,
              ),
              titleLarge: TextStyle(
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 30, 30, 30),
                fontSize: 32,
                fontFamily: GoogleFonts.lato().fontFamily,
              ),
            ),
        dividerTheme: const DividerThemeData(
          color: Colors.transparent,
          thickness: 0.5,
        ),
      ),
      // home: const LoginScreen(),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SplashScreen();
          }
          if (!snapshot.hasData && snapshot.data == null) {
            return const LoginScreen();
          } else if (snapshot.data!.email == "contato@maosnamassa.org") {
            return const AdminHomeScreen();
          } else {
            return const HomeScreen();
          }
        },
        //
      ),
    );
  }
}


//! Admin credentials:
// contato@maosnamassa.org
// FbhtBqGiibgmt9KCCoue