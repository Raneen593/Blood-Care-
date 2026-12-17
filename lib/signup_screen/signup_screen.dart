import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled/search_widget/blood_widgets.dart';
import 'package:untitled/signup_screen/varify_mail.dart';
import '../widgets/custombutton.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _signup() async {
    final password = _passwordController.text.trim();
    bool isStrongPassword(String password) {
      return password.length >= 8 &&
          RegExp(r'[A-Z]').hasMatch(password) &&
          RegExp(r'[a-z]').hasMatch(password) &&
          RegExp(r'[0-9]').hasMatch(password) &&
          RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
    }

    // Validate BEFORE creating the account
    if (!isStrongPassword(password)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password must contain at least 8 characters, '
              'uppercase, lowercase, number and special character.'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final cred =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: password,
      );

      // Save the name temporarily in Firebase Auth
      await cred.user!.updateDisplayName(
        _nameController.text.trim(),
      );

      // Send verification email
      await cred.user!.sendEmailVerification();

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const VerifyEmailScreen(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? 'Signup failed')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create an account',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Fill in the form below to get started',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              SizedBox(height: 30),
              Text('Name', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'Type name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text('Email', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Type your email',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              Text('Password', style: TextStyle(fontSize: 13)),
              SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              Text ("Password must contain special char , uppercase , numeric , lowercase char " ,
              style: TextStyle(
                color:  bloodRed,fontSize: 12
              ),),
              SizedBox(height: 24),
              CustomButton(
                title: 'Sign Up',
                onPressed: _signup,
                isLoading: _isLoading,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
