import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AmbulanceScreen extends StatelessWidget {
  const AmbulanceScreen({super.key});

  // دالة بتفتح تطبيق الاتصال في الموبايل
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      debugPrint('Could not launch $launchUri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Ambulance',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // صورة أو أيقونة كبيرة للإسعاف
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE), // أحمر فاتح
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE53935), width: 3),
              ),
              child: const Icon(
                Icons.local_hospital,
                size: 100,
                color: Color(0xFFE53935),
              ),
            ),
            const SizedBox(height: 30),

            const Text(
              'Emergency? Need Help?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'If you are in a critical situation and need immediate blood or medical assistance, please call the ambulance immediately.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 40),

            // زرار الاتصال
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(
                  Icons.phone_in_talk,
                  color: Colors.white,
                  size: 28,
                ),
                label: const Text(
                  'Call 123 (Ambulance)',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () => _makePhoneCall('123'), // بيطلب رقم 123
              ),
            ),

            const SizedBox(height: 20),

            // زرار بديل للطوارئ القصوى
            TextButton(
              onPressed: () => _makePhoneCall('122'), // رقم شرطة مثلاً
              child: const Text(
                'Call Police (122)',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
