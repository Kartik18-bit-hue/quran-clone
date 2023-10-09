import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/Onboarding.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';

import 'bookmark/bookmarked_verse_adapter.dart'; // Import the adapter
import 'hive_manager.dart';
import 'navigation_screen.dart';
// Import Hive manager file

Future<void> main() async {
  Hive.initFlutter();

  // Register the adapter
  Hive.registerAdapter(BookmarkedVerseAdapter());

  await openHiveBox(); // Call the openHiveBox function
  await Hive.openBox<Map>(
      'surahBox'); // Open the Hive box for storing Surah data
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<BookmarkProvider>(
            create: (context) => BookmarkProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'QURAN TAJWEED',
        theme: ThemeData(
          useMaterial3: true,
          primarySwatch: Colors.blue,
        ),
        home:const OnboardingScreen()

        // home: const NavigationScreen(index: 0),
      ),
    );
  }
}







