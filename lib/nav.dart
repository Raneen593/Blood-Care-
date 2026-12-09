import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:untitled/home/home.dart';
import 'package:untitled/profile_details_screen/profile_details_screen.dart';
import 'package:untitled/search_screen/search_home_screen.dart';
import 'package:untitled/more/more_screen.dart';

import '../widgets/bottom_nav_bar.dart';
import 'inbox/inbox_screen.dart';
import 'notification/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  List<Widget> screens = [home(), SearchHomeScreen(), MoreScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
