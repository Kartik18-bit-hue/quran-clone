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
      final scrollOffset =
          verseIndex * 200.0; // Adjust the scrolling offset as needed
      _scrollController.animateTo(
        scrollOffset,
        duration: Duration(seconds: 1), // You can adjust the duration
        curve: Curves.easeInOut,
      );
    }
  }

  bool isIqlabCharacter(String character) {
    // Implement your specific Iqlab detection logic here
    // Example: Check if the character is the Arabic letter "ب"
    return character == "ب";
  }

  // Modify the detectHukumIqlab function to accept a list of verse texts
  void detectHukumIqlab(List<String> verses) {
    for (var verse in verses) {
      bool isIqlabDetectedInVerse = isIqlabDetected(verse);
      // Handle the result for each verse (you can print or update the UI here)
      print('Hukum Iqlab Detected: $isIqlabDetectedInVerse');
    }
  }

  bool isIqlabDetected(String verse) {
    // Implement your specific Iqlab detection logic for a single verse
    // Example: Check if the verse text contains "ب"
    return verse.contains("ب");
  }

  bool isIqlabDetectedInVerse = false; // Initialize to false

  @override
  Widget build(BuildContext context) {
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
            icon: Icon(Icons.bookmarks),
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => groupBookmark()));
            },
          ),
          IconButton(
            icon: Icon(Icons.list),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SurahListScreen()));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: verses.length,
              itemBuilder: (BuildContext context, int index) {
                final verse = verses[index];
                final verseText = verse['text'];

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
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: 25,
                                fontFamily: 'MeQuran2',
                                color: Colors.black, // Default color
                              ),
                              children: [
                                for (int i = 0; i < verseText.length; i++)
                                  TextSpan(
                                    text: verseText[i],
                                    style: TextStyle(
                                      color: isIqlabDetectedInVerse &&
                                              isIqlabCharacter(verseText[i])
                                          ? Colors.blue
                                          : Colors.black,
                                    ),
                                  ),
                              ],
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
                      trailing: Column(
                        children: [
                          IconButton(
                            icon: bookmarkStatus[index]
                                ? Icon(Icons.bookmark)
                                : Icon(Icons.bookmark_border),
                            onPressed: () {
                              toggleBookmark(index, widget.surah['name'],
                                  widget.surah['id']);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}