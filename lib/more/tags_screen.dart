import 'package:flutter/material.dart';

import '../search_screen/tag_results_screen.dart';
import '../search_screen/tagtest.dart';

class TagsScreen extends StatelessWidget {
  const TagsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tags = ['#Urgent', '#Critical', '#Normal'];
    return Scaffold(
      appBar: AppBar(title: const Text('Tags', style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tags.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                tags[index],
                style: const TextStyle(
                  color: Color(0xFFE53935),
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: const Text(
                'View Blood Requests',
                style: TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      TagResultsScreen(tag: tags[index].replaceAll('#', '')),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
