import 'dart:core';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/const.dart';
import 'package:quran_tajweed3/navigation_screen.dart';
import 'package:share/share.dart';

import '../hive_manager.dart';
import 'Tajwid_Function/qalqalah.dart';
import 'Tajwid_Function/thick_ra.dart';
import 'arabic_numbers.dart'; // Import the file with the getArabicVerseNumber function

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
  bool isQalqalahInVerse = false;
  bool isThickRaDetectedInVerse = false;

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

  Color getCharacterColor(
      String currentCharacter, String verse, int currentIndex) {
    // Ensure that currentIndex is within valid bounds.
    if (currentIndex >= 1 && currentIndex < verse.length - 1) {
      // Get the current character, the character before, and the next character.
      String currentChar = verse[currentIndex];
      String beforeChar = verse[currentIndex - 1];
      String nextChar = verse[currentIndex + 1];

      if (isThickRaDetectedInVerse &&
          isThickRaCharacter(currentChar, nextChar, beforeChar)) {
        return Colors.blue;
      } else if (isQalqalahInVerse &&
          isQalqalahSughra(
              currentChar, beforeChar, nextChar, currentIndex, verse)) {
        return Colors.pink;
      }
    }

    if ((currentIndex == verse.length - 1) ||
        (currentIndex == verse.length - 2) ||
        (currentIndex == verse.length - 3)) {
      if (isQalqalahInVerse && isQalqalahKubra(currentIndex, verse)) {
        return Colors.pink;
      }
    }

    if ((currentIndex == verse.length - 1) ||
        (currentIndex == verse.length - 2) ||
        (currentIndex == verse.length - 3)) {
      if (isQalqalahInVerse && isQalqalahAkbar(currentIndex, verse)) {
        return Colors.pink;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 3) {
      if (isQalqalahInVerse && isQalqalahAkbarTengah(verse, currentIndex)) {
        return Colors.pink;
      }
    }

    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    var bookmark = Provider.of<BookmarkProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.center,
          child: Text(
            widget.surah['name'],
            style: const TextStyle(
              color: septenaryColor, // Set the font color to black
              fontWeight: FontWeight.bold, // Set the font weight to bold
            ),
          ),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(
          color:
              septenaryColor, // Set the color for the icons (back icon and list icon)
        ),
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: primaryColor),
              child: Center(
                child: Text(
                  'TAJWEED',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: septenaryColor,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.bookmarks),
              title: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NavigationScreen(index: 0),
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
                      builder: (_) => const NavigationScreen(index: 1),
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
                    isThickRaDetectedInVerse = !isThickRaDetectedInVerse;
                  });
                },
                child: Text(
                  isThickRaDetectedInVerse ? 'ThickRa ON' : 'ThickRa OFF',
                  style: TextStyle(
                    color: isThickRaDetectedInVerse ? Colors.green : Colors.red,
                    decoration: isThickRaDetectedInVerse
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
                    isQalqalahInVerse = !isQalqalahInVerse;
                  });
                },
                child: Text(
                  isQalqalahInVerse ? 'Qalqalah ON' : 'Qalqalah OFF',
                  style: TextStyle(
                    color: isQalqalahInVerse ? Colors.green : Colors.red,
                    decoration: isQalqalahInVerse
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: verses.length,
        itemBuilder: (BuildContext context, int index) {
          final verse = verses[index];
          final verseNumber = getArabicVerseNumber(
              verse['verse']); // Arabic verse number retrieval
          final verseText = '${verse['text']} ${('﴿$verseNumber﴾',)}';

          final subtitle = Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${verse['verse']}:${widget.surah['aya']}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: bookmarkStatus[index]
                        ? const Icon(
                            Icons.bookmark,
                            color: Colors.red,
                          )
                        : const Icon(
                            Icons.bookmark,
                            color: Colors.black,
                          ),
                    onPressed: () {
                      toggleBookmark(index, widget.surah['name'], bookmark);
                    },
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.share,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      final shareText =
                          '${widget.surah['name']} Ayat ${verse['verse']}:\n${verse['text']}';
                      Share.share(shareText);
                    },
                  ),
                ],
              ),
            ],
          );

          return Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withOpacity(
                      0.5), // Customize the shadow color and opacity
                  spreadRadius:
                      5, // Adjust the spread radius to control the shadow size
                  blurRadius:
                      7, // Adjust the blur radius to control the blurriness
                  offset: const Offset(0,
                      3), // Adjust the offset to control the shadow's position
                ),
              ],
              borderRadius: BorderRadius.circular(
                  10), // Adjust the border radius as needed
            ),
            child: Card(
              elevation:
                  0, // Set elevation to 0 to remove Card's default shadow
              color: septenaryColor,
              child: ListTile(
                title: Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: RichText(
                            textAlign: TextAlign.right,
                            // Add this line to align the entire RichText to the right
                            text: TextSpan(
                              style: const TextStyle(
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
                                        verse['text'] as String,
                                        i,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                subtitle: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: subtitle,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
