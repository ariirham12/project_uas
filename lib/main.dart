import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../screens/welcome.dart';
import '../screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
    apiKey: "AIzaSyB9F0QcsQV2R7EEqQI1SP0zIZ8p_tULDS4",
        authDomain: "uas-project-3e99e.firebaseapp.com",
        projectId: "uas-project-3e99e",
        storageBucket: "uas-project-3e99e.firebasestorage.app",
        messagingSenderId: "887880763630",
        appId: "1:887880763630:web:0e19c2e7ef46a82e514bff",
        measurementId: "G-01YR9QXL9Y",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}
