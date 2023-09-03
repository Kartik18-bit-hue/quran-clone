import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bookmark/group.dart';
import 'hive_manager.dart'; // Import your Hive manager file
import 'surah/surah_list.dart';
import 'bookmark/bookmarked_verse_adapter.dart'; // Import the adapter

Future<void> main() async {
  Hive.initFlutter();

  // Register the adapter
  Hive.registerAdapter(BookmarkedVerseAdapter());

  await openHiveBox(); // Call the openHiveBox function
  await Hive.openBox<Map>('surahBox'); // Open the Hive box for storing Surah data
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QURAN TAJWEED',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}); // Use 'Key?' instead of 'super.key'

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
                    builder: (context) => SurahListScreen(),
                  ),
                );
              },
              child: const Text('View all Surah'),
            ),
            SizedBox(height: 20), // Adding some spacing between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => groupBookmark(),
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
