import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:untitled/blood_request_screen/blood_request_secreen.dart';
import '../post_details_screen/post_details_screen.dart';
import '../search_widget/blood_widgets.dart';

class RecentBloodRequest extends StatelessWidget {
  final String? group;
  final  bool? vis ;

  const RecentBloodRequest({
    super.key,
    this.group,
    this.vis
  }
  );

  @override
  Widget build(BuildContext context) {
    int lim =3 ;
    if (!vis!)lim =100;
    return Column(
      children: [
        Visibility(
    child: TextButton(onPressed:() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BloodRequestSecreen()),
      );
    }, child: Text('Recent Blood Requests ', style: TextStyle(color: Colors.black ),)) ,visible: vis!, ) ,

        StreamBuilder<QuerySnapshot>(
          stream: () {
            Query query = FirebaseFirestore.instance
                .collection('requests');
                // .orderBy('createdAt', descending: true);

            if (group != null) {
              query = query.where('bloodType', isEqualTo: group);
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
                    ? 'No requests yet'
                    : 'No requests needed for $group',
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

                String dateStr = 'Just now';

                if (data['createdAt'] != null) {
                  Timestamp t = data['createdAt'];
                  dateStr =
                      DateFormat('dd MMM yyyy').format(t.toDate());
                }

                return RequestCard(
                  title:
                  '${data['urgency']} ${data['bloodType']} Blood Needed',
                  subtitle:
                  data['hospital'] ?? 'Hospital Name',
                  date: dateStr,
                  phone: null,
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
      ],
    );
  }
}