import 'package:flutter/material.dart';
import 'package:untitled/widgets/recentBloodRequests.dart';
import 'package:untitled/widgets/recent_donar.dart';
import '../search_widget/blood_widgets.dart';
class BloodSearchScreen extends StatelessWidget {
  final String group;
  const BloodSearchScreen({super.key, this.group = 'B+'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Blood Search for "$group"',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Text('Select place  ', style: TextStyle(fontSize: 11)),
                Icon(Icons.location_on_outlined, color: bloodRed, size: 15),
                Text('Dhaka', style: TextStyle(color: bloodRed, fontSize: 11)),
              ],
            ),
          ),

          // 1. قسم المتبرعين
          RecentDonar(group: group,vis : true),
          const SizedBox(height: 20),

          // 2. قسم الطلبات اللي محتاجة الفصيلة دي (مع التاريخ الحقيقي)
          RecentBloodRequest(group: group, vis: true,),

        ],
      ),
    );
  }
}
