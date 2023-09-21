import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/surah/surah_list.dart';

import '../bookmark/group.dart';
import '../hive_manager.dart';

class SurahDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> surah;
  final int verseIndex; // Add this field to specify the verse to scroll to
  final int surahIndex;

  const SurahDetailsScreen({
    Key? key,
    required this.surah,
    required this.verseIndex,
    required this.surahIndex,
  }) : super(key: key);

  @override
  SurahDetailsScreenState createState() => SurahDetailsScreenState();
}

class SurahDetailsScreenState extends State<SurahDetailsScreen> {
  final ScrollController _scrollController = ScrollController();
  late List<Map<String, dynamic>> verses;
  late List<bool> bookmarkStatus;
  bool isIqlabDetectedInVerse = false;
  bool isFathahDetectedInVerse = false;
  bool isDhommahDetectedInVerse = false;

  @override
  void initState() {
    super.initState();
    verses = List.from(widget.surah['verses']);
    bookmarkStatus =
        List.generate(verses.length, (index) => isVerseBookmarked(index));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollToVerse(widget.verseIndex);
    });
  }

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
    final box = Hive.box<model.BookmarkedVerse>('bookmarked_verses');
    final indexToRemove = box.values.toList().indexWhere((bookmark) =>
        bookmark.text == verseText && bookmark.verse == verseVerse);

    if (isBookmarked && indexToRemove >= 0) {
      removeBookmark(indexToRemove);
      bookmarkProvider.update(box.values.toList()[indexToRemove], false);
      showSnackbar('Bookmark removed!', Colors.red);
    } else {
      addBookmark(bookmark);
      bookmarkProvider.update(bookmark, true);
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
      final scrollOffset = verseIndex * 200.0;
      _scrollController.animateTo(
        scrollOffset,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOut,
      );
    }
  }

  Color getCharacterColor(String character, String verse, String s) {
    if (isIqlabDetectedInVerse && isIqlabCharacter(character)) {
      return Colors.blue;
    } else if (isFathahDetectedInVerse && isFathahCharacter(character)) {
      return Colors.red;
    } else if (isDhommahDetectedInVerse && DhommahCharacter(character)) {
      return Colors.yellowAccent;
    } else {
      return Colors.black;
    }
  }

  bool isIqlabCharacter(String character) {
    return character == "ب";
  }

  bool isFathahCharacter(String character) {
    return character == "ﱔ" ||
        character == "ﱁ" ||
        character == "ﱺ" ||
        character == "ﱧ";
  }

  bool DhommahCharacter(String character) {
    return character == "ﱨ" || character == "ﱂ" || character == "ﱻ";
  }

  @override
  Widget build(BuildContext context) {
    var bookmark = Provider.of<BookmarkProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surah['name']),
      ),
      body: ListView.builder(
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
                          color: Colors.black,
                        ),
                        children: [
                          for (int i = 0; i < verseText.length; i++)
                            TextSpan(
                              text: verseText[i],
                              style: TextStyle(
                                color: getCharacterColor(
                                    verseText[i],
                                    verse['text']
                                        as String, // Access the 'text' field in the verse map
                                    'Iqlab'), // Replace 'Iqlab' with the desired hukum name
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
          );
        },
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.grey),
              child: Image.network(
                  'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif'),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SurahListScreen(),
                    ),
                  );
                },
                child: const Text('SURAH LIST'),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GroupBookmark(),
                    ),
                  );
                },
                child: const Text('BOOKMARK PAGE'),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  setState(() {
                    isIqlabDetectedInVerse = !isIqlabDetectedInVerse;
                  });
                },
                child: Text(
                  isIqlabDetectedInVerse ? 'IQLAB ON' : 'IQLAB OFF',
                  style: TextStyle(
                    color: isIqlabDetectedInVerse ? Colors.green : Colors.red,
                    decoration: isIqlabDetectedInVerse
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  setState(() {
                    isFathahDetectedInVerse = !isFathahDetectedInVerse;
                  });
                },
                child: Text(
                  isFathahDetectedInVerse ? 'FATHAH ON' : 'FATHAH OFF',
                  style: TextStyle(
                    color: isFathahDetectedInVerse ? Colors.green : Colors.red,
                    decoration: isFathahDetectedInVerse
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  setState(() {
                    isDhommahDetectedInVerse = !isDhommahDetectedInVerse;
                  });
                },
                child: Text(
                  isDhommahDetectedInVerse ? 'Dhommah ON' : 'Dhommah OFF',
                  style: TextStyle(
                    color: isDhommahDetectedInVerse ? Colors.green : Colors.red,
                    decoration: isDhommahDetectedInVerse
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
