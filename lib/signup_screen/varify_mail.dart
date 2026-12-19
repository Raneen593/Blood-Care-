import 'dart:async';

import 'package:BloodCare/signup_screen/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../profile_setup/personal_info_screen.dart';


class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  // المدة قبل حذف الحساب لو ما اتفعّلش
  static const Duration deleteAfter = Duration(seconds: 10);

  bool isLoading = false;
  bool _navigated = false;
  int _secondsLeft = deleteAfter.inSeconds;

  Timer? _deleteTimer;
  Timer? _checkTimer;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();

    // تايمر الحذف
    _deleteTimer = Timer(deleteAfter, _deleteIfNotVerified);

    // عداد تنازلي للعرض بس
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      }
    });

    // تشيك تلقائي كل ثانيتين
    _checkTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      try {
        await FirebaseAuth.instance.currentUser?.reload();
        final updated = FirebaseAuth.instance.currentUser;

        if (updated != null && updated.emailVerified) {
          await checkVerification();
        }
      } catch (_) {}
    });
  }

  void _cancelTimers() {
    _deleteTimer?.cancel();
    _checkTimer?.cancel();
    _countdownTimer?.cancel();
  }

  Future<void> _deleteIfNotVerified() async {
    _checkTimer?.cancel();
    _countdownTimer?.cancel();

    try {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;

      // آخر تأكد قبل الحذف
      if (user != null && user.emailVerified) {
        await checkVerification();
        return;
      }

      await user?.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        await FirebaseAuth.instance.signOut();
      }
    } catch (_) {}

    if (!mounted || _navigated) return;
    _navigated = true;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('The account was deleted because you did not activate the email'),
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) =>  SignupScreen()),
    );
  }

  Future<void> checkVerification() async {
    if (_navigated) return;
    setState(() => isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;

      await user?.reload();

      final updatedUser = FirebaseAuth.instance.currentUser;

      if (!mounted) return;

      if (updatedUser != null && updatedUser.emailVerified) {
        _navigated = true;
        _cancelTimers();

        // Save user data ONLY after email verification
        await FirebaseFirestore.instance
            .collection('users')
            .doc(updatedUser.uid)
            .set({
          'name': updatedUser.displayName ?? '',
          'email': updatedUser.email,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => PersonalInfoScreen(),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Email is not verified yet.'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> resendEmail() async {
    try {
      await FirebaseAuth.instance.currentUser?.sendEmailVerification();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification email sent again!'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not send email: $e')),
      );
    }
  }

  Future<void> cancelAndDeleteAccount() async {
    _cancelTimers();

    try {
      await FirebaseAuth.instance.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        await FirebaseAuth.instance.signOut();
      }
    } catch (_) {}

    if (!mounted || _navigated) return;
    _navigated = true;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) =>  SignupScreen()),
    );
  }

  @override
  void dispose() {
    _cancelTimers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Email')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.mark_email_read_outlined,
                size: 70,
                color: Colors.red,
              ),
              const SizedBox(height: 20),
              const Text(
                'Check your email',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'We sent you a verification link. '
                    'Please verify your email to continue.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Account will be deleted in $_secondsLeft s if not verified',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isLoading ? null : checkVerification,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text('I have verified my email'),
              ),
              TextButton(
                onPressed: resendEmail,
                child: const Text('Resend verification email'),
              ),
              TextButton(
                onPressed: isLoading ? null : cancelAndDeleteAccount,
                child: const Text('Cancel and use another email'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}