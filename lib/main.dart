import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // ضيفي دي

import 'authWrapper.dart';
import 'firebase_options.dart'; // ضيفي دي

import 'package:untitled/splash/splash_screen.dart'; // تأكدي من المسار

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blood Care',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
