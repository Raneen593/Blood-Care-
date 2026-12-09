import 'package:flutter/material.dart';

class DonateUsScreen extends StatelessWidget {
  const DonateUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donate Us' , style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFE53935),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.volunteer_activism, color: Colors.white, size: 50),
                SizedBox(height: 16),
                Text(
                  'You can help us by donating if you want to help our activities.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                SizedBox(height: 16),
                Text(
                  'For donate please contact us:',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                Text(
                  'info@mail.com  |  +88 123 456 789',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'See who helped us',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          _buildPersonCard('Ronald Richards'),
          _buildPersonCard('Theresa Webb'),
          _buildPersonCard('Kathryn Murphy'),
        ],
      ),
    );
  }

  Widget _buildPersonCard(String name) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
