import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../post_details_screen/post_details_screen.dart';
import '../search_widget/blood_widgets.dart';

class TagResultsScreen extends StatelessWidget {
  final String tag;
  const TagResultsScreen({super.key, this.tag = 'Urgent'});

  @override
  Widget build(BuildContext context) {
    final cleanTag = tag.replaceAll('#', '');
    final formattedTag =
        cleanTag[0].toUpperCase() + cleanTag.substring(1).toLowerCase();

    return Scaffold(
      appBar: AppBar(
        title: Text(tag),
        centerTitle: true,
        leading: const BackButton(),
        toolbarHeight: 55,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('requests')
            .where('urgency', isEqualTo: formattedTag)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: bloodRed),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No requests found for this tag',
                style: TextStyle(color: Colors.grey),
              ),
            );
          }

          final docs = snapshot.data!.docs;
          return ListView(
            padding: const EdgeInsets.all(12),
            children: docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;

              String dateStr = 'Just now';
              if (data['createdAt'] != null) {
                Timestamp t = data['createdAt'];
                dateStr = DateFormat('dd MMM yyyy').format(t.toDate());
              }

              return
              //   RequestCard(
              //   title: '${data['urgency']} ${data['bloodType']} Blood Needed',
              //   subtitle: data['hospital'] ?? 'Hospital Name',
              //   date: dateStr, // تمرير التاريخ
              // );
                RequestCard(
                  title:
                  '${data['urgency']} ${data['bloodType']} Blood Needed',
                  subtitle:
                  data['hospital'] ?? 'Hospital Name',
                  date: dateStr,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PostDetailsScreen(
                        requestDoc: doc,
                      ),
                    ),
                  ),
                );
            }).toList(),
          );
        },
      ),
    );
  }
}
