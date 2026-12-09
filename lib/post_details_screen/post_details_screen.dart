import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../profile_details_screen/profile_details_screen.dart';
import '../widgets/custombutton.dart'; // ضفنا الاستدعاء ده عشان نروح للبروفايل

class PostDetailsScreen extends StatelessWidget {
  final DocumentSnapshot? requestDoc; // بنستقبل الريكويست هنا

  const PostDetailsScreen({super.key, this.requestDoc});

  @override
  Widget build(BuildContext context) {
    // بنجيب البيانات من الريكويست اللي اتبعت
    final data = requestDoc?.data() as Map<String, dynamic>?;

    final bloodType = data?['bloodType'] ?? '?';
    final hospital = data?['hospital'] ?? 'Hospital Name';
    final urgency = data?['urgency'] ?? 'Normal';
    final city = data?['city'] ?? 'Cairo';
    final requesterId = data?['userId']; // بنجيب الـ ID بتاع صاحب الطلب

    String dateStr = 'Just now';
    if (data?['createdAt'] != null) {
      Timestamp t = data!['createdAt'];
      dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(t.toDate());
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Post Details',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFCDD2), width: 3),
                ),
                child: Center(
                  child: Text(
                    bloodType,
                    style: const TextStyle(
                      color: Color(0xFFFF4D4D),
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '$urgency $bloodType Blood Needed',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 6),
            Text(
              dateStr,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 20),

            // تفاصيل الطلب
            _buildDetailRow(
              Icons.local_hospital_outlined,
              'Hospital',
              hospital,
            ),
            _buildDetailRow(Icons.location_city_outlined, 'City', city),
            _buildDetailRow(Icons.warning_amber_rounded, 'Urgency', urgency),
            _buildDetailRow(Icons.bloodtype_outlined, 'Blood Type', bloodType),

            const SizedBox(height: 30),

            // الزرار اللي بيوديك على بروفايل الشخص عشان تكلمه
            if (requesterId != null)
              CustomButton(
                title: 'View Requester Profile & Contact',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfileDetailsScreen(userId: requesterId),
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // زرار احتياطي لو مفيش ID
            if (requesterId == null)
              const Text(
                'Cannot contact requester. Missing ID.',
                style: TextStyle(color: Colors.grey),
              ),
          ],
        ),
      ),
    );
  }

  static Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFFFEBEB),
            child: Icon(icon, size: 18, color: const Color(0xFFFF4D4D)),
          ),
          const SizedBox(width: 14),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
