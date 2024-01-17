import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
      orElse: () => {'name': '', 'verses': [], 'id': -1}, // Add 'id' field
    );

    if (matchingSurah['name'].isNotEmpty) {
      final surahId = matchingSurah['id']; // Extract surahId from JSON data

      // Navigate to SurahDetailsScreen with surahId
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SurahDetailsScreen(
            surah: matchingSurah, // Pass the entire Surah data
            verseIndex: bookmarkedVerse.verse,
            surahIndex: bookmarkedVerse.suraId,
            surahId: surahId, // Pass the extracted surahId
          ),
        ),
      );
    } else {
      // Handle if the surah data was not found
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!
              .surah_data_not_found
              .replaceFirst('\$surahName', surahName)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: primaryColor,
            title: Text(
              AppLocalizations.of(context)!.bookmark,
              style: TextStyle(
                color: senaryColor,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          backgroundColor: primaryColor,
          body: Column(
            children: [
              Container(
                width: double.infinity, // Take up the available width
                padding: const EdgeInsets.all(24.0),
              ),
              Expanded(
                child:
                    Consumer<BookmarkProvider>(builder: (context, snapshot, _) {
                  return snapshot.allBookmarkedVerses.isEmpty
                      ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/yellow_bookmark.png',
                            width: 70, // Set the desired width
                            height: 70, // Set the desired height
                            ), // Replace 'your_image.png' with your image file
                            SizedBox(height: 10), // Adjust the height between the image and text as needed
                            Text(
                              AppLocalizations.of(context)!.no_bookmarked_verse,
                              style: TextStyle(color: senaryColor, fontSize: 18),
                            ),
                          ],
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
                                borderRadius: BorderRadius.circular(15),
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
                                  '${AppLocalizations.of(context)!.verse} ${bookmarkedVerse.verse}',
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
                                      icon: Image.asset(
                                        'assets/images/trash.png',
                                        width: 27,
                                        height: 27,
                                      ),
                                       onPressed: () {
                                        // Find the index of the bookmarked verse
                                        int index = snapshot.allBookmarkedVerses.indexOf(bookmarkedVerse);
                                        // Use the BookmarkProvider to delete the bookmarked verse
                                        Provider.of<BookmarkProvider>(context, listen: false).deleteBookmark(index);
                                      },
                                    ),
                                    IconButton(
                                      icon: Image.asset(
                                        'assets/images/share.png', // Replace with your image asset path
                                        width: 24, // Adjust width as needed
                                        height: 24, // Adjust height as needed
                                      ),
                                      onPressed: () {
                                        final customShareText =
                                            'Surah: ${bookmarkedVerse.name}\nAyat: ${bookmarkedVerse.verse}\n${bookmarkedVerse.text}';
                                        Share.share(
                                          customShareText,
                                          subject:
                                              'Surah Details', // Optional subject for sharing
                                        );
                                      },
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                }),
              ),
            ],
          )),
    );
  }
}
