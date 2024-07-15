import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:quran_tajweed3/bookmark/group.dart';
import 'package:quran_tajweed3/surah/surah_list.dart';
import 'package:quran_tajweed3/tajwid/tajwid_list.dart';
import '../const.dart';
import '../drawer_menu/menu.dart';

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
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: primaryColor,
          title: Text(AppLocalizations.of(context)!.app_title),
          leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),
        ),
        backgroundColor: primaryColor,
        body: list.elementAt(_index),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.0), // Adjust radius as needed
              topRight: Radius.circular(15.0), // Adjust radius as needed
            ),
            color: Colors.white, // Adjust the background color of the box
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.0), // Adjust radius as needed
              topRight: Radius.circular(20.0), // Adjust radius as needed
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
                      image: AssetImage('assets/images/note.png'),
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
        drawer: const Menu(),
      ),
    );
  }
}
