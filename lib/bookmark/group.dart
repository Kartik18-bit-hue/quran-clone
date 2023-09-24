import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:share/share.dart';

import '../const.dart';
import '../surah/surah_details.dart';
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
            surahIndex: bookmarkedVerse.suraId,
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
        backgroundColor: primaryColor,
        body: Column(
          children: [
            Container(
              width: double.infinity, // Take up the available width
              padding: const EdgeInsets.all(24.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    'BOOKMARK',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                      color: septenaryColor,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child:
                  Consumer<BookmarkProvider>(builder: (context, snapshot, _) {
                return snapshot.allBookmarkedVerses.isEmpty
                    ? const Center(
                        child: Text(
                          'No Bookmarked Verses',
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      )
                    : ListView.builder(
                        itemCount: snapshot.allBookmarkedVerses.length,
                        itemBuilder: (context, index) {
                          final bookmarkedVerse =
                              snapshot.allBookmarkedVerses[index];
                          return Card(
                            color: secondaryColor,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: ListTile(
                              title: Text(
                                bookmarkedVerse.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                'Ayat ${bookmarkedVerse.verse}',
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                              onTap: () {
                                handleItemTap(bookmarkedVerse);
                              },
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.bookmark),
                                    onPressed: () {
                                      // Handle bookmark button tap
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.share),
                                    onPressed: () {
                                      Share.share(
                                        'Surah: ${bookmarkedVerse.name}\nAyat: ${bookmarkedVerse.verse}',
                                        subject: 'Surah Details',
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
              }),
            ),
          ],
        ));
  }
}
