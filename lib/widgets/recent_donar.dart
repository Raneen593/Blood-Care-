import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../post_details_screen/post_details_screen.dart';
import '../profile_details_screen/profile_details_screen.dart';
import '../search_widget/blood_widgets.dart';

class RecentDonar extends StatelessWidget {
  final String? group;
  final bool? vis ;

  const RecentDonar({
    super.key,
    this.group,
    this.vis
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (vis!)
        const ScreenTitle("Recent Blood Donars"),

        StreamBuilder<QuerySnapshot>(
          stream: group == null
              ? FirebaseFirestore.instance
              .collection('donors')
              .limit(3)
              .snapshots()
              : FirebaseFirestore.instance
              .collection('donors')
              .where('blood', isEqualTo: group)
              .snapshots(),

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  color: bloodRed,
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Text(
                group == null
                    ? 'No donors yet'
                    : 'No donors found for $group',
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              );
            }

            final docs = snapshot.data!.docs;

            return Column(
              children: docs.map((doc) {
                final data =
                doc.data() as Map<String, dynamic>;

                return RequestCard(
                  title: data['name'] ?? 'Unknown',
                  phone: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProfileDetailsScreen(
                        userId: doc.id,
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}