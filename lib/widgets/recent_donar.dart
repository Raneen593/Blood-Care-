import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:untitled/blood_donar/bloodDonarScreen.dart';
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

        Visibility(
          child: TextButton(onPressed:() {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BloodDonarSecreen()),
            );
          }, child: Text("Recent Blood Donars", style: TextStyle(color: Colors.black ),)) ,visible: vis!, ) ,

        StreamBuilder<QuerySnapshot>(
          stream: () {
            Query query = FirebaseFirestore.instance.collection('donors');

            if (group != null) {
              query = query.where('blood', isEqualTo: group);
            }

            if (vis == true) {
              query = query.limit(3);
            }

            return query.snapshots();
          }(),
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
                  phone: data['phone'],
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