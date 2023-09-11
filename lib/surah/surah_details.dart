import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/hive_manager.dart';
import '../bookmark/group.dart';
import 'surah_list.dart';

class SurahDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> surah;
  final int verseIndex; // Add this field to specify the verse to scroll to

  SurahDetailsScreen({required this.surah, required this.verseIndex});

  @override
  _SurahDetailsScreenState createState() => _SurahDetailsScreenState();
}

class _SurahDetailsScreenState extends State<SurahDetailsScreen> {
  final ScrollController _scrollController = ScrollController();
  late List<Map<String, dynamic>> verses;
  late List<bool> bookmarkStatus;

  @override
  void initState() {
    super.initState();
    verses = List.from(widget.surah['verses']);
    bookmarkStatus =
        List.generate(verses.length, (index) => isVerseBookmarked(index));

    // Scroll to the specified verse when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollToVerse(widget.verseIndex);
    });
  }

  // Check if a verse is bookmarked
  bool isVerseBookmarked(int verseIndex) {
    final box = Hive.box<model.BookmarkedVerse>('bookmarked_verses');
    final verseText = verses[verseIndex]['text'];
    return box.values.any((bookmark) => bookmark.text == verseText);
  }

  void toggleBookmark(int verseIndex, String surahName, int surahId) async {
    final verseText = verses[verseIndex]['text'];
    final verseVerse = verses[verseIndex]['verse'];
    final bookmark =
        model.BookmarkedVerse(surahId, verseText, verseVerse, surahName);

    final isBookmarked = isVerseBookmarked(verseIndex);

    if (isBookmarked) {
      final box = Hive.box<model.BookmarkedVerse>('bookmarked_verses');
      final indexToRemove = box.values.toList().indexWhere((bookmark) =>
          bookmark.text == verseText && bookmark.verse == verseVerse);

      if (indexToRemove >= 0) {
        removeBookmark(indexToRemove);
        // Show a red snackbar for deletion
        showSnackbar('Bookmark removed!', Colors.red);
      }
    } else {
      addBookmark(bookmark);
      // Show a green snackbar for addition
      showSnackbar('Bookmark added!', Colors.green);
    }

    setState(() {
      bookmarkStatus[verseIndex] = !isBookmarked;
    });
  }

  void showSnackbar(String message, Color backgroundColor) {
    final snackBar = SnackBar(
      content: Text(message),
      duration: Duration(seconds: 2),
      backgroundColor: backgroundColor,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

void scrollToVerse(int verseIndex) {
  if (verseIndex >= 0 && verseIndex < verses.length) {
    final scrollOffset = verseIndex * 200.0; // Adjust the scrolling offset as needed
    _scrollController.animateTo(
      scrollOffset,
      duration: Duration(seconds: 1), // Adjust the duration
      curve: Curves.easeInOut,
    );
  }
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
          IconButton(
            icon: Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => SurahListScreen()));
            },
          ),
        ],
      ),
      body: ListView.builder(
        controller: _scrollController, // Use the scroll controller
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
                    toggleBookmark(index, widget.surah['name'], widget.surah['id']);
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