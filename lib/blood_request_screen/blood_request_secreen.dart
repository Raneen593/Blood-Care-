import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:BloodCare/widgets/recentBloodRequests.dart';
import '../post_details_screen/post_details_screen.dart'; // ضفنا دي

class BloodRequestSecreen extends StatefulWidget {
  const BloodRequestSecreen({super.key});

  @override
  State<BloodRequestSecreen> createState() => _BloodRequestSecreenState();
}

class _BloodRequestSecreenState extends State<BloodRequestSecreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Blood Request',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(12),
          child: RecentBloodRequest(vis: false,))
    );
  }
}
