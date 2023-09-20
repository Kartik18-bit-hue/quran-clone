import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/hive_manager.dart';

import '../bookmark/group.dart';
import 'surah_list.dart';

class SurahDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> surah;
  final int verseIndex; // Add this field to specify the verse to scroll to
  final int surahIndex;
  const SurahDetailsScreen({
    super.key,
    required this.surah,
    required this.verseIndex,
    required this.surahIndex,
  });

  @override
  SurahDetailsScreenState createState() => SurahDetailsScreenState();
}

class SurahDetailsScreenState extends State<SurahDetailsScreen> {
  final ScrollController _scrollController = ScrollController();
  late List<Map<String, dynamic>> verses;
  late List<bool> bookmarkStatus;
  late Map<String, bool> applyIqlab; // Change to a map
  late List<TextSpan> highlightedTextSpans;

  @override
  void initState() {
    super.initState();
    verses = List.from(widget.surah['verses']);
    bookmarkStatus =
        List.generate(verses.length, (index) => isVerseBookmarked(index));
    applyIqlab = {}; // Initialize Iqlab map as empty
    highlightedTextSpans =
        List.generate(verses.length, (index) => TextSpan(text: ''));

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

  void toggleBookmark(int verseIndex, String surahName,
      BookmarkProvider bookmarkProvider) async {
    final verseText = verses[verseIndex]['text'];
    final verseVerse = verses[verseIndex]['verse'];
    final bookmark = model.BookmarkedVerse(
        verseText, verseVerse, surahName, widget.surahIndex);

    final isBookmarked = isVerseBookmarked(verseIndex);

    if (isBookmarked) {
      final box = Hive.box<model.BookmarkedVerse>('bookmarked_verses');
      final indexToRemove = box.values.toList().indexWhere((bookmark) =>
          bookmark.text == verseText && bookmark.verse == verseVerse);

      if (indexToRemove >= 0) {
        removeBookmark(indexToRemove);
        // remove from provider
        bookmarkProvider.update(box.values.toList()[indexToRemove], false);
        // Show a red snackbar for deletion
        showSnackbar('Bookmark removed!', Colors.red);
      }
    } else {
      addBookmark(bookmark);
      // add to provider
      bookmarkProvider.update(bookmark, true);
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
      duration: const Duration(seconds: 2),
      backgroundColor: backgroundColor,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void scrollToVerse(int verseIndex) {
    if (verseIndex >= 0 && verseIndex < verses.length) {
      final scrollOffset =
          verseIndex * 200.0; // Adjust the scrolling offset as needed
      _scrollController.animateTo(
        scrollOffset,
        duration: const Duration(seconds: 1), // Adjust the duration
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var bookmark = Provider.of<BookmarkProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surah['name']),
        actions: [
          ElevatedButton(
            onPressed: () {
              List<String> allVerseTexts = [];

              for (var verse in widget.surah['verses']) {
                String verseText = verse['text'];
                allVerseTexts.add(verseText);
              }

              // Detect Hukum Iqlab for all verses
              detectHukumIqlab(allVerseTexts);

              // Toggle isIqlabDetectedInVerse when the button is pressed
              setState(() {
                isIqlabDetectedInVerse = !isIqlabDetectedInVerse;
              });
            },
            child: Text(isIqlabDetectedInVerse ? 'Iqlab' : 'Iqlab'), // Change button text
          ),
          IconButton(
            icon: const Icon(Icons.bookmarks),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const GroupBookmark()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SurahListScreen()));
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
                      style: const TextStyle(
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
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                trailing: IconButton(
                  icon: bookmarkStatus[index]
                      ? const Icon(Icons.bookmark)
                      : const Icon(Icons.bookmark_border),
                  onPressed: () {
                    toggleBookmark(index, widget.surah['name'], bookmark);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
