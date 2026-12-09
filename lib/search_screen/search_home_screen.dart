import 'package:flutter/material.dart';
import 'package:untitled/search_screen/tagtest.dart';
import '../search_widget/blood_widgets.dart';
import '../search_widget/searchfield.dart';
import '../widgets/blood_group.dart';
import '../widgets/recentBloodRequests.dart';
import '../widgets/recent_donar.dart';
import 'tag_results_screen.dart';

class SearchHomeScreen extends StatelessWidget {
  const SearchHomeScreen({super.key});



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Search',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          searchModel(),
          const SizedBox(height: 17),
          bloodGroup(),
          const SizedBox(height: 12),
          const ScreenTitle('Best Tags'),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: ['#Urgent', '#Critical', '#Normal']
                .map(
                  (tag) => ActionChip(
                    label: Text(
                      tag,
                      style: const TextStyle(color: bloodRed, fontSize: 10),
                    ),
                    backgroundColor: const Color(0xFFFFF0F1),
                    side: BorderSide.none,
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            TagResultsScreen(tag: tag.replaceAll('#', '')),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),

          RecentBloodRequest(vis: true),

          const SizedBox(height: 12),
          RecentDonar(vis:true),
        ],
      ),
    );
  }
}
