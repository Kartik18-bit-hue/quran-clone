import 'package:flutter/material.dart';
import 'package:quran_tajweed3/bookmark/group.dart';
import 'package:quran_tajweed3/surah/surah_list.dart';
import 'package:quran_tajweed3/tajwid_list/tajwid_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
    const GroupBookmark(),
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
        backgroundColor: Color(0XFF495057),
        body: list.elementAt(_index),
        bottomNavigationBar: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: SizedBox(
            height: 70,
            child: BottomNavigationBar(
              currentIndex: _index,
              onTap: (v) {
                setState(() {
                  _index = v;
                });
              },
              items: [
                BottomNavigationBarItem(
                  backgroundColor: tertiaryColor,
                  icon: Icon(
                    Icons.list,
                    color: _index == 0 ? primaryColor : Colors.black,
                  ),
                  label: AppLocalizations.of(context)!.surah_list,
                ),
                BottomNavigationBarItem(
                  backgroundColor: tertiaryColor,
                  icon: Icon(
                    Icons.bookmark,
                    color: _index == 1 ? primaryColor : Colors.black,
                  ),
                  label: AppLocalizations.of(context)!.bookmark,
                ),
                BottomNavigationBarItem(
                  backgroundColor: tertiaryColor,
                  icon: Icon(
                    Icons.book,
                    color: _index == 2 ? primaryColor : Colors.black,
                  ),
                  label: AppLocalizations.of(context)!.tajweed_list,
                ),
              ],
              selectedItemColor: primaryColor, // Selected label color
              unselectedItemColor: Colors.black, // Unselected label color
            ),
          ),
        ),
      ),
    );
  }
}
