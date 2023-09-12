import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';

import '../surah/surah_details.dart';
import '../surah/surah_list.dart';
import 'bookmarked_verse_model.dart';

class GroupBookmark extends StatefulWidget {
  const GroupBookmark({super.key});

  @override
  GroupBookmarkState createState() => GroupBookmarkState();
}

class GroupBookmarkState extends State<GroupBookmark> {
  List<Map<String, dynamic>> surahData = [];

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  Future<void> loadSurahData() async {
    final jsonString = await rootBundle.loadString('assets/json/surahs.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      surahData = jsonData.cast<Map<String, dynamic>>();
    });
  }

  Future<void> handleItemTap(BookmarkedVerse bookmarkedVerse) async {
    final surahName = bookmarkedVerse.name;

    // Find the matching surah data based on its name
    final matchingSurah = surahData.firstWhere(
      (surah) => surah['name'] == surahName,
      orElse: () =>
          {'name': '', 'verses': []}, // Return an empty map as a placeholder
    );

    if (matchingSurah['name'].isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SurahDetailsScreen(
            surah: matchingSurah, // Pass the entire Surah data
            verseIndex: bookmarkedVerse.verse, // Corrected
            surahIndex: bookmarkedVerse.suraId, verses: [],
          ),
        ),
      );
    } else {
      // Handle if the surah data was not found
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Surah data not found for $surahName.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarked'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SurahListScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<BookmarkProvider>(builder: (context, snapshot, _) {
        return snapshot.allBookmarkedVerses.isEmpty
            ? const Center(
                child: Text(
                  'No Bookmarked Verses',
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: snapshot.allBookmarkedVerses.length,
                itemBuilder: (context, index) {
                  final bookmarkedVerse = snapshot.allBookmarkedVerses[index];

                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 4,
                    child: ListTile(
                      title: Text(
                        bookmarkedVerse.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Ayat ${bookmarkedVerse.verse}',
                        style: const TextStyle(
                          fontSize: 16, // Adjust the font size as needed
                        ),
                      ),
                      onTap: () {
                        handleItemTap(bookmarkedVerse);
                      },
                    ),
                  );
                },
              );
      }),
    );
  }
}
