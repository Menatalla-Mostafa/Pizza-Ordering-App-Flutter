import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. Added Firebase import
import 'navigation/AppRoutes.dart';
import 'navigation/RouterGenerator.dart';
import 'utiles/shared_pref.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Check the flag from shared_pref.dart
  bool loggedIn = await AuthPrefs.checkLoginStatus();

  runApp(MyApp(isLoggedIn: loggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pizza Shop',
      // If true, go home. If false, go to signup/login.
      initialRoute: isLoggedIn ? AppRoutes.home : AppRoutes.signup,
      onGenerateRoute: RouterGenerator.generateRoute,
    );
  }
}