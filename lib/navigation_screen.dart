import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:quran_tajweed3/bookmark/group.dart';
import 'package:quran_tajweed3/surah_list.dart';
import 'package:quran_tajweed3/tajwid_list.dart';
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
        backgroundColor: Color(0xff9c6644),
        body: list.elementAt(_index),
        bottomNavigationBar: ClipRRect(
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
                  backgroundColor: secondaryColor,
                icon: const Image(
                  image: AssetImage('assets/images/quran.png'),
                  width: 30, // Customize the width of the image
                  height: 30, // Customize the height of the image
                  ),
                     label: AppLocalizations.of(context)!.surah_list,
                ),

                BottomNavigationBarItem(
                  backgroundColor: secondaryColor,
                icon: const Image(
                  image: AssetImage('assets/images/bookmark.png'),
                  width: 30, // Customize the width of the image
                  height: 30, // Customize the height of the image
                  ),
                     label: AppLocalizations.of(context)!.bookmark,
                ),

                BottomNavigationBarItem(
                  backgroundColor: secondaryColor,
                icon: const Image(
                  image: AssetImage('assets/images/sticky-note.png'),
                  width: 30, // Customize the width of the image
                  height: 30, // Customize the height of the image
                  ),
                     label: AppLocalizations.of(context)!.tajweed_list,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
