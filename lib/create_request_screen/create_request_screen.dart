import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:BloodCare/widgets/custombutton.dart';

class CreateRequestScreen extends StatefulWidget {
  @override
  State<CreateRequestScreen> createState() => _CreateRequestState();
}

class _CreateRequestState extends State<CreateRequestScreen> {
  String? bloodType;
  String? urgency;
  final _hospitalController = TextEditingController() , cityController = TextEditingController(); // ضفنا الكونترولر هنا

  @override
  void dispose() {
    _hospitalController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    if (bloodType == null ||
        cityController.text.trim().isEmpty ||
        _hospitalController.text.trim().isEmpty ||
        urgency == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    // إظهار علامة التحميل
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await FirebaseFirestore.instance.collection('requests').add({
        'bloodType': bloodType,
        'city': cityController.text.trim(),
        'hospital': _hospitalController.text.trim(),
        'urgency': urgency,
        'userId': FirebaseAuth.instance.currentUser?.uid,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      Navigator.pop(context); // يقفل علامة التحميل
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Request Submitted Successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context); // يرجع للشاشة اللي قبلها
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context); // يقفل علامة التحميل
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Create Request',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Blood Type', style: TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: bloodType,
              decoration: const InputDecoration(
                hintText: 'Select blood type',
                border: OutlineInputBorder(),
              ),
              items: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => bloodType = v),
            ),
            const SizedBox(height: 16),
            const Text('City', style: TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            TextField(
              controller:cityController ,
              decoration: const InputDecoration(
                hintText: 'City ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Hospital', style: TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            TextField(
              controller: _hospitalController, // ربطنا الكونترولر هنا
              decoration: const InputDecoration(
                hintText: 'Hospital name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Urgency', style: TextStyle(fontSize: 13)),
            const SizedBox(height: 12),
            Row(
              children: ['Normal', 'Urgent', 'Critical'].map((u) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(u),
                      selected: urgency == u,
                      selectedColor: const Color(0xFFE53935),
                      labelStyle: TextStyle(
                        color: urgency == u ? Colors.white : Colors.black,
                      ),
                      onSelected: (_) => setState(() => urgency = u),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            CustomButton(title: 'Submit Request', onPressed:  _submitRequest)
          ],
        ),
      ),
    );
  }
}
