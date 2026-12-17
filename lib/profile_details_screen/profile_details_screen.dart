import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../chat/chat_screen.dart';

class ProfileDetailsScreen extends StatelessWidget {
  final String? userId; // لو جاي من ريكويست، بياخد الـ ID بتاع صاحب الريكويست
  const ProfileDetailsScreen({super.key, this.userId});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) await launchUrl(launchUri);
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final Uri launchUri = Uri.parse("https://wa.me/$phoneNumber");
    if (await canLaunchUrl(launchUri))
      await launchUrl(launchUri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    // لو مفيش ID متمرر، يبقى ده بروفايلي أنا
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    final targetUid = userId ?? currentUid;
    final isMyProfile = (targetUid == currentUid);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          title: Text(
            isMyProfile ? 'My Profile' : ' Profile Details',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('donors')
              .doc(targetUid)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFFFF4D4D)),
              );
            }

            final userData = snapshot.data?.data() as Map<String, dynamic>?;
            final name = userData?['name'] ?? 'Unknown User';
            final blood = userData?['blood'] ?? '? Blood';
            final phone = userData?['phone'] ?? '';

            return Column(
              children: [
                const SizedBox(height: 10),
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  blood,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 16),

                // الزراير دي بتظهر بس لو أنا ببص على بروفايل حد تاني
                if (!isMyProfile)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF4D4D),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              // بنروح لصفحة الشات ونبعت الـ ID والاسم
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChatScreen(
                                    receiverId: targetUid.toString(),
                                    receiverName: name,
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              'Chat Now',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFFF4D4D)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              if (phone.isNotEmpty) _makePhoneCall(phone);
                            },
                            child: const Text(
                              'Call',
                              style: TextStyle(color: Color(0xFFFF4D4D)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 16),
                const TabBar(
                  indicatorColor: Color(0xFFFF4D4D),
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  tabs: [
                    Tab(text: 'About'),
                    Tab(text: 'Requests'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      // تبويب البيانات
                      SingleChildScrollView(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow(
                              Icons.person_outline,
                              'Age',
                              userData?['age']?.toString() ?? 'Not set',
                            ),
                            _buildInfoRow(
                              Icons.male_outlined,
                              'Gender',
                              userData?['gender']?.toString() ?? 'Not set',
                            ),
                            _buildInfoRow(
                              Icons.location_city_outlined,
                              'City',
                              userData?['location']?.toString() ?? 'Not set',
                            ),
                            _buildInfoRow(
                              Icons.phone_outlined,
                              'Mobile',
                              phone.isNotEmpty ? phone : 'Not set',
                            ),
                            // عشان ما يظهرش لكل الناس
                            if (isMyProfile)
                            _buildInfoRow(
                              Icons.email_outlined,
                              'Email',
                              userData?['email']?.toString() ?? 'Not set',
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'About User',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              userData?['about']?.toString() ??
                                  'No description',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // تبويب الطلبات
                      StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('requests')
                            .where('userId', isEqualTo: targetUid)
                            .snapshots(),
                        builder: (context, reqSnapshot) {
                          if (reqSnapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (!reqSnapshot.hasData ||
                              reqSnapshot.data!.docs.isEmpty) {
                            return const Center(
                              child: Text('No requests found.'),
                            );
                          }

                          final docs = reqSnapshot.data!.docs;
                          return ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: docs.length,
                            itemBuilder: (context, index) {
                              final reqData =
                                  docs[index].data() as Map<String, dynamic>;

                              String dateStr = 'Just now';
                              if (reqData['createdAt'] != null) {
                                Timestamp t = reqData['createdAt'];
                                dateStr = DateFormat('dd MMM yyyy')
                                    .format(t.toDate());
                              }

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFFFCDD2),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          reqData['bloodType'] ?? '?',
                                          style: const TextStyle(
                                            color: Color(0xFFFF4D4D),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${reqData['urgency']} ${reqData['bloodType']} Blood Needed',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          reqData['hospital'] ?? 'Hospital',
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontSize: 11,
                                          ),
                                        ),
                                        Text(
                                          dateStr,
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: const Color(0xFFFFEBEB),
            child: Icon(icon, size: 12, color: const Color(0xFFFF4D4D)),
          ),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
