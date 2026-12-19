import 'package:BloodCare/profile_details_screen/profile_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../create_request_screen/create_request_screen.dart';
import '../create_donate_screen/create_donate_screen.dart';
import '../inbox/inbox_screen.dart';
import '../login_screen/login_screen.dart';
import 'organization_screen.dart';
import 'ambulance_screen.dart';
import 'tags_screen.dart';
import 'donate_us_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context)  {
    //  ID بتاع المستخدم اللي داخل دلوقتي
    final uid = FirebaseAuth.instance.currentUser?.uid;


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'More',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          // زرار تسجيل الخروج
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
                    (route) => false,
              );
            },
          ),
          const SizedBox(width: 10),
        ],
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 1. كارت البروفايل
            StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('donors')
                  .doc(uid)
                  .snapshots(),
              builder: (context, snapshot) {
                String name = 'User Name';
                String blood = 'Blood Group: ?';
                final doc = snapshot.data;
                if (snapshot.hasData && snapshot.data!.exists) {
                  final data = snapshot.data!.data() as Map<String, dynamic>;
                  name = data['name'] ?? 'User Name';
                  blood = 'Blood Group: ${data['blood'] ?? '?'}';
                }

                return InkWell(
                    onTap: () {
                      if (doc == null || !doc.exists) return;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileDetailsScreen(
                          ),
                        ),
                      );
                    },
                    child:Container(

                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE53935), // اللون الأحمر
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: Color(0xFFE53935),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        blood,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ));
              },
            ),
            const SizedBox(height: 24),

            // 2. القائمة (الأزرار)
            _buildMenuItem(
              context,
              'Create Request Blood',
              Icons.water_drop,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CreateRequestScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Create Donate Blood',
              Icons.bloodtype,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateDonateScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Blood Donat Organization',
              Icons.business,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrganizationScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Ambulance',
              Icons.local_hospital,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AmbulanceScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Inbox',
              Icons.inbox,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const InboxScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Tags',
              Icons.local_offer,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TagsScreen()),
              ),
            ),
            _buildMenuItem(
              context,
              'Donate Us',
              Icons.volunteer_activism,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DonateUsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة بتعمل شكل الزرار في القائمة
  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE), // أحمر فاتح
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFFE53935), size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
