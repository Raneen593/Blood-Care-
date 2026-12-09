import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../chat/chat_screen.dart'; // ضفنا استدعاء الشات

class OrganizationScreen extends StatelessWidget {
  const OrganizationScreen({super.key});

  // دالة الاتصال
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blood Donat Organization' ,style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ببعت لكل منظمة ID وهمي عشان الشات يشتغل
          _buildOrgCard(
            context,
            'Red Crescent',
            'Dhaka, Bangladesh',
            '(406) 555-0120',
            'org_red_crescent',
          ),
          _buildOrgCard(
            context,
            'Sandhani',
            'Dhaka Medical College',
            '(239) 555-0108',
            'org_sandhani',
          ),
          _buildOrgCard(
            context,
            'Quantum Foundation',
            'Dhanmondi, Dhaka',
            '(219) 555-0114',
            'org_quantum',
          ),
        ],
      ),
    );
  }

  Widget _buildOrgCard(
    BuildContext context,
    String name,
    String location,
    String phone,
    String orgId,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.business, color: Colors.blue, size: 30),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.red),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.phone, size: 14, color: Colors.red),
                    const SizedBox(width: 4),
                    Text(
                      phone,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    // زرار الشات
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE53935),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        onPressed: () {
                          // بيفتح الشات مع الـ ID الوهمي
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChatScreen(
                                receiverId: orgId,
                                receiverName: name,
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Chat Now',
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
