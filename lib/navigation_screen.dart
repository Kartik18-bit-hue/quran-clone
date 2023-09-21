import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:quran_tajweed3/surah/surah_list.dart';
import 'package:quran_tajweed3/tajwid_list/tajwid_list.dart';

import 'bookmark/group.dart';
import 'const.dart';

class NavigationScreen extends StatefulWidget {
  final int index;
  const NavigationScreen({required this.index, Key? key}) : super(key: key);

  @override
  NavigationScreenState createState() => NavigationScreenState();
}

class NavigationScreenState extends State<NavigationScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  late int _index;
  var list = [
    SurahListScreen(),
    GroupBookmark(),
    TajwidList(),
  ];
  @override
  void initState() {
    _index = widget.index;
    super.initState();
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: list.elementAt(_index),
        bottomNavigationBar: Container(
          height: 80,
          child: Container(
            margin: EdgeInsets.only(right: 10, left: 10),
            child: GNav(
              rippleColor: quaternaryColor,
              hoverColor: quaternaryColor,
              haptic: true,
              tabBorderRadius: 15,
              tabActiveBorder: Border.all(color: Colors.black, width: 1),
              tabBorder: Border.all(color: Colors.grey, width: 1),
              tabShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8)
              ],
              curve: Curves.easeOutExpo,
              duration: Duration(milliseconds: 900),
              color: Colors.grey[800],
              activeColor: Colors.white,
              iconSize: 40,
              tabBackgroundColor: Colors.purple.withOpacity(0.1),
              gap: 2,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 5),
              tabs: [
                GButton(
                  icon: Icons.home,
                  iconSize: 40,
                  text: 'SURAH LIST',
                ),
                GButton(
                  icon: Icons.bookmark,
                  iconSize: 40,
                  text: 'BOOKMARK',
                ),
                GButton(
                  icon: Icons.book,
                  iconSize: 40,
                  text: 'TAJWEED',
                ),
              ],
              selectedIndex: _index,
              onTabChange: (index) {
                setState(() {
                  _index = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
