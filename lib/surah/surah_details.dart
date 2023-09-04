// Import the necessary packages and files
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart'
    as model; // Import your model class with an alias
import 'package:quran_tajweed3/hive_manager.dart'; 
import '../bookmark/group.dart';

class SurahDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> surah;

   SurahDetailsScreen({required this.surah});


  @override
  _SurahDetailsScreenState createState() => _SurahDetailsScreenState();
}

class _SurahDetailsScreenState extends State<SurahDetailsScreen> {
  late List<Map<String, dynamic>> verses;
  late List<Map<String, dynamic>> names;
  late List<bool> bookmarkStatus;

  @override
  void initState() {
    super.initState();
    verses = List.from(widget.surah['verses']);
    //names = List.from(widget.surah['name']);

    // Initialize bookmarkStatus based on saved bookmarks
    bookmarkStatus =
        List.generate(verses.length, (index) => isVerseBookmarked(index));
  }

  // Check if a verse is bookmarked
  bool isVerseBookmarked(int verseIndex) {
    final box = Hive.box<model.BookmarkedVerse>(
        'bookmarked_verses'); // Use the alias 'model'
    final verseText = verses[verseIndex]['text'];
    return box.values.any((bookmark) => bookmark.text == verseText);
  }

  void toggleBookmark(int verseIndex, String surahName) async {
    final verseText = verses[verseIndex]['text'];
    final verseVerse = verses[verseIndex]['verse'];
    //final name = names[surahIndex]['name'];

    final bookmark =
        model.BookmarkedVerse(verseText, verseVerse, surahName); // Use the alias 'model'

    // Check if the verse is already bookmarked
    final isBookmarked = isVerseBookmarked(verseIndex);

    if (isBookmarked) {
      // Find the index of the bookmark in the Hive box
      final box = Hive.box<model.BookmarkedVerse>(
          'bookmarked_verses'); // Use the alias 'model'
      final indexToRemove = box.values.toList().indexWhere((bookmark) =>
          bookmark.text == bookmark.text && bookmark.verse == bookmark.verse);

      if (indexToRemove >= 0) {
        // Remove the bookmark if found
        removeBookmark(indexToRemove);
      }
    } else {
      // Add the bookmark if it's not bookmarked
      addBookmark(bookmark);
    }

    setState(() {
      bookmarkStatus[verseIndex] = !isBookmarked; // Update the bookmark status
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surah['name']),
        actions: [
          IconButton(
            icon: Icon(Icons.bookmarks),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => groupBookmark()));
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: verses.length,
        itemBuilder: (BuildContext context, int index) {
          final verse = verses[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 4,
              color: Colors.blue[100],
              child: ListTile(
                title: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      verse['text'],
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 25,
                        fontFamily: 'MeQuran2',
                      ),
                    ),
                  ),
                ),
                subtitle: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Verse ${verse['verse']}',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                trailing: IconButton(
                  icon: bookmarkStatus[index]
                      ? Icon(Icons.bookmark)
                      : Icon(Icons.bookmark_border),
                  onPressed: () {
                    toggleBookmark(index, widget.surah['name']);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
