import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/surah/al-fatihah.dart';

import 'bookmark/bookmarked_verse_adapter.dart'; // Import the adapter
import 'bookmark/group.dart';
import 'hive_manager.dart'; // Import Hive manager file
import 'surah/surah_list.dart';

Future<void> main() async {
  Hive.initFlutter();

  // Register the adapter
  Hive.registerAdapter(BookmarkedVerseAdapter());

  await openHiveBox(); // Call the openHiveBox function
  await Hive.openBox<Map>(
      'surahBox'); // Open the Hive box for storing Surah data
  runApp(
      const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: alfatihah()));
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
        title: 'QURAN TAJWEED',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QURAN TAJWEED'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SurahListScreen(),
                  ),
                );
              },
              child: const Text('View all Surah'),
            ),
            const SizedBox(height: 20), // Adding some spacing between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GroupBookmark(),
                  ),
                );
              },
              child: const Text('Bookmark'),
            ),
          ],
        ),
      ),
    );
  }
}
