import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/const.dart';
import 'package:quran_tajweed3/navigation_screen.dart';

import 'package:quran_tajweed3/surah/Tajwid_Function/mad2_harakat.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/mad45_harakat.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/qalqalah.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/thick_ra.dart';
import 'package:share/share.dart';

import '../hive_manager.dart';
import 'Tajwid_Function/idgham_bilaghunnah.dart';
import 'Tajwid_Function/ikhfa_hakiki.dart';
import 'arabic_numbers.dart'; // Import the file with the getArabicVerseNumber function
import 'language_page.dart';

class SurahDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> surah;
  final int verseIndex; // Add this field to specify the verse to scroll to
  final int surahIndex;
  final int surahId;
  

  const SurahDetailsScreen({
    Key? key,
    required this.surah,
    required this.verseIndex,
    required this.surahIndex,
    required this.surahId,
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
  bool isMadInVerse = false;
  bool isHarakat2DetectedInVerse = false;
  bool isIdghamDetectedInVerse = false;
  bool isIkhfaDetectedInVerse = false;


  // Add a variable to track the current translation language
  String currentTranslationLanguage = 'English';
  String currentFlagAsset = 'assets/images/malaysia.png';

  //quran_translation
  Future<String> _loadQuranTranslationAsset() async {
    return await rootBundle
        .loadString('assets/json/translation.json');
  }

  List<QuranTranslation>? translation1;
  List<QuranTranslation>? translation2;
  String filteredSurahId = '';

  bool isEng = true;

  Future<List<QuranTranslation>> translationData() async {
    String jsonString = await _loadQuranTranslationAsset();
    final jsonResponse = json.decode(jsonString);

    List<QuranTranslation> translations = [];
    for (var translationData in jsonResponse['data'].values) {
      if (translationData['translation_id'] == '2') {
        translations.add(QuranTranslation.fromJson(translationData));
      }
    }

    return translations;
  }

  Future<List<QuranTranslation>> translationData1() async {
    String jsonString = await _loadQuranTranslationAsset();
    final jsonResponse = json.decode(jsonString);

    List<QuranTranslation> translations1 = [];
    for (var translationData in jsonResponse['data'].values) {
      if (translationData['translation_id'] == '3') {
        translations1.add(QuranTranslation.fromJson(translationData));
      }
    }

    return translations1;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      updateTranslation();
    });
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

  Color getCharacterColor(String currentCharacter, String verse,
      int currentIndex) {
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

    if ((currentIndex == 0 || currentIndex == 1 || currentIndex == 2)) {
      if (isHarakat2DetectedInVerse && isMadAsli2(currentIndex, verse)) {
        return Colors.orange;
      } else if (isIkhfaDetectedInVerse && ikhfaHakiki2 (currentIndex, verse)) {
        return Colors.green;
      }
    }

    if ((currentIndex == verse.length - 1) ||
        (currentIndex == verse.length - 2) ||
        (currentIndex == verse.length - 3) ||
        (currentIndex == verse.length - 4) ||
        (currentIndex == verse.length - 5)) {
      if (isQalqalahInVerse && isQalqalahKubra(currentIndex, verse)) {
        return Colors.pink;
      } else if (isQalqalahInVerse && isQalqalahAkbar(currentIndex, verse)) {
        return Colors.pink;
      } else if (isHarakat2DetectedInVerse &&
          isMadAridhLissukun(currentIndex, verse)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && isMadIwad(currentIndex, verse)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && isMadLin(currentIndex, verse)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse &&
          isMadAsli2(currentIndex, verse)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && isMadAsli3(currentIndex, verse)) {
        return Colors.orange;
      } else if (isIkhfaDetectedInVerse && ikhfaHakiki2(currentIndex, verse)) {
        return Colors.green;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 3) {
      if (isQalqalahInVerse && isQalqalahAkbarTengah(verse, currentIndex)) {
        return Colors.pink;
      } else if (isMadInVerse && MadJaizMunfasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadSilahTawilah(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadWajibMuttasil(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadWajibMuttasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadJaizMunfasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadJaizMunfasil3(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && MadWajibMuttasil3(verse, currentIndex)) {
        return Colors.green;
      } else if (isHarakat2DetectedInVerse &&
          isMadSilahQasirah(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && isMadBadal(verse, currentIndex)) {
        return Colors.orange;
      }else if (isIkhfaDetectedInVerse && ikhfaHakiki3(verse, currentIndex)) {
        return Colors.green;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 4) {
      if (isHarakat2DetectedInVerse && isMadLin2(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse &&
          isMadAsli(verse, currentIndex)) {
        return Colors.orange;
      } else if (isMadInVerse && MadJaizMunfasil(verse, currentIndex)) {
        return Colors.green;
      } else if (isIdghamDetectedInVerse && idghamBilaghunnah(verse, currentIndex)) {
        return Colors.green;
      } else if (isIkhfaDetectedInVerse && ikhfaHakiki(verse, currentIndex)) {
        return Colors.green;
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
            child: Container(
              child: Row(
                children: [
                  Text(
                    widget.surah['name'],
                    style: const TextStyle(
                      color: septenaryColor, // Set the font color to black
                      fontWeight: FontWeight
                          .bold, // Set the font weight to bold
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        // Toggle between Malay and English translations

                        currentTranslationLanguage =
                        currentTranslationLanguage == 'Malay'
                            ? 'English'
                            : 'Malay';

                        // Toggle between Malaysian and US flags
                        currentFlagAsset =
                        currentFlagAsset == 'assets/images/malaysia.png'
                            ? 'assets/images/british.png'
                            : 'assets/images/malaysia.png';
                      });
                    },
                    child: Image.asset(
                      currentFlagAsset,
                      width: 25, // Adjust the width as needed
                      height: 25, // Adjust the height as needed
                    ),
                  ),
                ],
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
              DrawerHeader(
                decoration: BoxDecoration(color: primaryColor),
                child: Center(
                  child: Text(
                    AppLocalizations.of(context)!.tajweed_title,
                    style: const TextStyle(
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
                  child: Text(AppLocalizations.of(context)!.surah_list_hb),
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
                  child: Text(
                    AppLocalizations.of(context)!.bookmark_page_hb,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.blue,
                ),
                title: GestureDetector(
                  onTap: () {
                    setState(() {
                      isThickRaDetectedInVerse = !isThickRaDetectedInVerse;
                    });
                  },
                  child: Text(
                    isThickRaDetectedInVerse ? 'ThickRa ON' : 'ThickRa OFF',
                    style: TextStyle(
                      color: isThickRaDetectedInVerse ? Colors.green : Colors
                          .red,
                      decoration: isThickRaDetectedInVerse
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.green,
                ),
                title: GestureDetector(
                  onTap: () {
                    setState(() {
                      isIdghamDetectedInVerse = !isIdghamDetectedInVerse;
                    });
                  },
                  child: Text(
                    isIdghamDetectedInVerse
                        ? 'IdghamBilaghunnah ON'
                        : 'IdghamBilaghunnah OFF',
                    style: TextStyle(
                      color: isIdghamDetectedInVerse ? Colors.green : Colors
                          .red,
                      decoration: isIdghamDetectedInVerse
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.green,
                ),
                title: GestureDetector(
                  onTap: () {
                    setState(() {
                      isIkhfaDetectedInVerse = !isIkhfaDetectedInVerse;
                    });
                  },
                  child: Text(
                    isIkhfaDetectedInVerse ? 'IkhfaHakiki ON' : ' IkhfaHakiki OFF',
                    style: TextStyle(
                      color: isIkhfaDetectedInVerse ? Colors.green : Colors.red,
                      decoration: isIkhfaDetectedInVerse
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.pink,
                ),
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
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.green,
                ),
                title: GestureDetector(
                  onTap: () {
                    setState(() {
                      isMadInVerse = !isMadInVerse;
                    });
                  },
                  child: Text(
                    isMadInVerse ? 'Mad 4/5 Harakat ON' : 'Mad 4/5 Harakat OFF',
                    style: TextStyle(
                      color: isMadInVerse ? Colors.green : Colors.red,
                      decoration: isMadInVerse
                          ? TextDecoration.underline
                          : TextDecoration.none,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.orange, // Set the color to orange
                ),
                title: GestureDetector(
                  onTap: () {
                    setState(() {
                      isHarakat2DetectedInVerse = !isHarakat2DetectedInVerse;
                    });
                  },
                  child: Text(
                    isHarakat2DetectedInVerse
                        ? 'Mad 2 Harakat ON'
                        : 'Mad 2 Harakat OFF',
                    style: TextStyle(
                      color:
                      isHarakat2DetectedInVerse ? Colors.green : Colors.red,
                      decoration: isHarakat2DetectedInVerse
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
            final verseText = '${verse['text']} ${('﴿$verseNumber﴾', )}';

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
                        // Determine which translation to include based on the selected language
                        String translationText =
                        currentTranslationLanguage == 'Malay'
                            ? translation1![index].text // Use translation1
                            : translation2![index].text; // Use translation2

                        // Customize the shared text here by formatting it as you desire
                        final shareText =
                            'Surah: ${widget.surah['name']}'
                            ', Ayat: ${verse['verse']}'
                            '\n${verse['text']}'
                            '\n$translationText';

                        Share.share(shareText);
                      },
                    )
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
                margin: const EdgeInsets.all(
                    6.0), // Set margin to control spacing (0 for no padding)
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
                  subtitle: Column(
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: subtitle,
                        ),
                      ),
                      if (translation1 != null && translation2 != null)
                        Container(
                          padding: const EdgeInsets.all(8.0),
                          margin: const EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: Colors.grey, // Set the background color
                            borderRadius:
                            BorderRadius.circular(9), // Set the corner radius
                          ),
                          child: Column(
                            children: [
                              Text(
                                currentTranslationLanguage == 'Malay'
                                    ? translation1![index].text
                                    : translation2![index].text,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    Future<void> updateTranslation() async {
      List<QuranTranslation> newData = await translationData();
      List<QuranTranslation> newData1 = await translationData1();
      setState(() {
        translation1 = newData
            .where((element) => element.sura_id == widget.surahId.toString())
            .toList();
      });
      setState(() {
        translation2 = newData1
            .where((element) => element.sura_id == widget.surahId.toString())
            .toList();
      });
    }
  }


