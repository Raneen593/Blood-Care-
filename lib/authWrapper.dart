import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:BloodCare/onboarding/onboarding_screen.dart';
import '../nav.dart';
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // لسه بنحدد حالة المستخدم
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // المستخدم عامل Login
        if (snapshot.hasData) {
          return HomeScreen() ;
        }

        // المستخدم مش عامل Login
        return  OnboardingScreen();
      },
    );
  }
}