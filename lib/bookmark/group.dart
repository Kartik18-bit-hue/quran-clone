import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../surah/surah_details.dart';
import '../surah/surah_list.dart';
import 'bookmarked_verse_model.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class groupBookmark extends StatefulWidget {
  @override
  _GroupBookmarkState createState() => _GroupBookmarkState();
}

class _GroupBookmarkState extends State<groupBookmark> {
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
    final box = Hive.box<BookmarkedVerse>('bookmarked_verses');
    final List<BookmarkedVerse> allBookmarkedVerses = [];

    for (int index = 0; index < box.length; index++) {
      final bookmark = box.getAt(index);
      if (bookmark != null) {
        allBookmarkedVerses.add(bookmark);
      }
    }

    // Sort the list by bookmarkedVerse.id
    allBookmarkedVerses.sort((a, b) => a.id.compareTo(b.id));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarked'),
        actions: [
          IconButton(
            icon: Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SurahListScreen()),
              );
            },
          ),
        ],
      ),
      body: allBookmarkedVerses.isEmpty
          ? Center(
              child: Text(
                'No Bookmarked Verses',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: allBookmarkedVerses.length,
              itemBuilder: (context, index) {
                final bookmarkedVerse = allBookmarkedVerses[index];

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  child: ListTile(
                    title: Text(
                      bookmarkedVerse.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Ayat ${bookmarkedVerse.verse}', // Added ${bookmarkedVerse.verse}
                      style: TextStyle(
                        fontSize: 16, // Adjust the font size as needed
                      ),
                    ),
                    onTap: () {
                      handleItemTap(bookmarkedVerse);
                    },
                  ),
                );
              },
            ),
    );
  }
}