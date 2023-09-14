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
      appBar: null,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFa3a3a3), Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: const Icon(Icons.list),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SurahListScreen()),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "BookMark", // Your text here
                    style: TextStyle(
                      color: Color(0xff004F54),
                      fontSize: 40,
                    ),
                  ),
                ),
              ),
              Consumer<BookmarkProvider>(builder: (context, snapshot, _) {
                return snapshot.allBookmarkedVerses.isEmpty
                    ? const Center(
                        child: Text(
                          'No Bookmarked Verses',
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    : Expanded(
                        child: ListView.builder(
                          itemCount: snapshot.allBookmarkedVerses.length,
                          itemBuilder: (context, index) {
                            final bookmarkedVerse =
                                snapshot.allBookmarkedVerses[index];

                            return Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              child: ListTile(
                                title: Text(
                                  bookmarkedVerse.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                                subtitle: Text(
                                  'Ayat ${bookmarkedVerse.verse}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        16, // Adjust the font size as needed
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
              }),
            ],
          ),
        ),
      ),
    );
  }
}
