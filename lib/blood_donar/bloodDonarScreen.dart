import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:untitled/widgets/recent_donar.dart';

class BloodDonarSecreen extends StatefulWidget {
  const BloodDonarSecreen({super.key});

  @override
  State<BloodDonarSecreen> createState() => _BloodDonarSecreenState();
}

class _BloodDonarSecreenState extends State<BloodDonarSecreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Blood Donors',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: RecentDonar(vis : false))
    );
  }
}
