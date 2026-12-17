import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../blood_donar/bloodDonarScreen.dart';
import '../create_donate_screen/create_donate_screen.dart';
import '../create_request_screen/create_request_screen.dart';
import '../inbox/inbox_screen.dart';
import '../notification/notification_screen.dart';
import '../blood_request_screen/blood_request_secreen.dart';
import '../profile_details_screen/profile_details_screen.dart'; // ضفنا دي
import '../search_widget/searchfield.dart';
import '../widgets/blood_group.dart';
import '../widgets/recentBloodRequests.dart';
import '../widgets/recent_donar.dart';
import 'active_as.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List<String> type = [
    "Blood Donar",
    "Blood Recepent",
    "Create Post ",
    "Blood Given",
  ];
  List<FaIcon> iccon = [
    const FaIcon(FontAwesomeIcons.droplet, color: Colors.red),
    const FaIcon(FontAwesomeIcons.kitMedical, color: Colors.red),
    const FaIcon(FontAwesomeIcons.droplet, color: Colors.red),
    const FaIcon(FontAwesomeIcons.briefcaseMedical, color: Colors.red),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          // زرار البروفايل
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileDetailsScreen(),
                ),
              );
            },
          ),
          // أيقونة الإشعارات
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationScreen(),
                ),
              );
            },
          ),

          // أيقونة الرسائل مع عدّاد الرسايل الجديدة
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('chat_rooms')
                .where(
                  'users',
                  arrayContains: FirebaseAuth.instance.currentUser?.uid,
                )
                .snapshots(),
            builder: (context, snapshot) {
              int unreadCount = 0;

              if (snapshot.hasData) {
                final docs = snapshot.data!.docs;
                final currentUserId = FirebaseAuth.instance.currentUser?.uid;

                for (var doc in docs) {
                  final data = doc.data() as Map<String, dynamic>;
                  Timestamp? lastMsgTime = data['timestamp'];
                  Timestamp? myLastReadTime = data['lastRead_$currentUserId'];
                  String? lastSenderId =
                      data['lastMessageSenderId']; // بنجيب مين اللي بعت

                  // بنحسب لو الرسالة جديدة ومش أنا اللي بعتها
                  if (lastMsgTime != null &&
                      (myLastReadTime == null ||
                          lastMsgTime.compareTo(myLastReadTime) > 0) &&
                      lastSenderId != currentUserId) {
                    unreadCount++;
                  }
                }
              }

              return IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const InboxScreen(),
                    ),
                  );
                },
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.mail_outline,
                      color: Colors.black,
                      size: 26,
                    ),
                    if (unreadCount > 0)
                      Positioned(
                        right: -4,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Center(
                            child: Text(
                              unreadCount > 9 ? '9+' : unreadCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),


        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            searchModel(),

            const SizedBox(height: 20),
            Image.asset(
              "assets/images/home_banner.png",
              width: double.infinity,
            ),

            // Active as Group Section Title
            const Text(
              'Active AS',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),



            StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('donors')
                  .snapshots(),
              builder: (context, donorsSnapshot) {
                if (donorsSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (donorsSnapshot.hasError) {
                  return const Text("Failed to load donors count");
                }

                final donorsCount = donorsSnapshot.data!.size;

                return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('requests')
                      .snapshots(),
                  builder: (context, requestsSnapshot) {
                    if (requestsSnapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (requestsSnapshot.hasError) {
                      return const Text("Failed to load requests count");
                    }

                    final reqCount = requestsSnapshot.data!.size;

                    final about = [
                      "$donorsCount Donors",
                      "$reqCount Requests",
                      "it's Easy! 3 step",
                      "it's Easy! 1 step",
                    ];

                    return GridView.builder(
                      itemCount: type.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2,
                      ),
                      itemBuilder: (context, index) {
                        VoidCallback action;

                        if (index == 0) {
                          action = () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BloodDonarSecreen(),
                            ),
                          );
                        } else if (index == 1) {
                          action = () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BloodRequestSecreen(),
                            ),
                          );
                        } else if (index == 2) {
                          action = () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateRequestScreen(),
                            ),
                          );
                        } else {
                          action = () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CreateDonateScreen(),
                            ),
                          );
                        }

                        return ActiveAs(
                          onTap: action,
                          type: type[index],
                          about: about[index],
                          iccon: iccon[index],
                        );
                      },
                    );
                  },
                );
              },
            ),

            // Blood Group Section Title
            bloodGroup(),
            const SizedBox(height: 24),

            // Recent Blood Request
            RecentBloodRequest(vis: true,),
            const SizedBox(height: 24),

            // Recent Blood Donor
            RecentDonar(vis : true),

          ],
        ),
      ),
    );
  }
}


Future<int> getCounts({required String coll }) async {
  final donorsSnapshot = await FirebaseFirestore.instance
      .collection(coll)
      .count()
      .get();

  return
    donorsSnapshot.count ?? 0;
}
