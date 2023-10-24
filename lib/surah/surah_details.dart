import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/const.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/mad2_harakat.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/mad45_harakat.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/qalqalah.dart';
import 'package:quran_tajweed3/surah/Tajwid_Function/thick_ra.dart';
import 'package:quran_tajweed3/tajwid_list.dart';
import 'package:share/share.dart';

import '../bookmark/group.dart';
import '../hive_manager.dart';
import '../main.dart';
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
  bool isHarakat2DetectedInVerse = false; //Tajwid Function

  bool isAllSwitchesOn = false; //all Tajwid Function

  void toggleAllSwitches(bool value) {
    setState(() {
      isAllSwitchesOn = value;
      isThickRaDetectedInVerse = value;
      isQalqalahInVerse = value;
      isMadInVerse = value;
      isHarakat2DetectedInVerse = value;
    });
  }

  // Add a variable to track the current translation language
  late String currentTranslationLanguage;
  late String currentFlagAsset;

  //quran_translation
  Future<String> _loadQuranTranslationAsset() async {
    return await rootBundle.loadString('assets/json/translation.json');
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
    currentTranslationLanguage = MyApp.of(context)!.getLocale().languageCode;
    print(currentTranslationLanguage);
    if (currentTranslationLanguage == "ms_MY") {
      setState(() {});
      currentFlagAsset = 'assets/images/malaysia.png';
    } else {
      setState(() {});
      currentFlagAsset = 'assets/images/british.png';
    }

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

  Color getCharacterColor(
      String currentCharacter, String verse, int currentIndex) {
    if (currentIndex >= 1 && currentIndex < verse.length - 1) {
      if (isThickRaDetectedInVerse && thickRa(verse, currentIndex)) {
        return Colors.blue;
      } else if (isQalqalahInVerse && qalqalahSughra(verse, currentIndex)) {
        return Colors.pink;
      }
    }
    if ((currentIndex == 0 || currentIndex == 1 || currentIndex == 2 || currentIndex == 3)) {
      if (isHarakat2DetectedInVerse && madAsli2(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli3(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse &&
          madSilahQasirah2(verse, currentIndex)) {
        return Colors.orange;
      } else if (isMadInVerse && madWajibMuttasil4(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madWajibMuttasil5(verse, currentIndex)) {
        return Colors.green;
      }
    }

    if ((currentIndex == verse.length - 1) ||
        (currentIndex == verse.length - 2) ||
        (currentIndex == verse.length - 3) ||
        (currentIndex == verse.length - 4) ||
        (currentIndex == verse.length - 5)) {
      if (isQalqalahInVerse && qalqalahKubra(verse, currentIndex)) {
        return Colors.pink;
      } else if (isQalqalahInVerse && qalqalahAkbar(verse, currentIndex)) {
        return Colors.pink;
      } else if (isHarakat2DetectedInVerse &&
          madAridhLissukun(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madIwad(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madLin(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli4(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli5(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli6(verse, currentIndex)) {
        return Colors.orange;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 3) {
      if (isQalqalahInVerse && qalqalahAkbarTengah(verse, currentIndex)) {
        return Colors.pink;
      } else if (isMadInVerse && madJaizMunfasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madSilahTawilah(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madWajibMuttasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madJaizMunfasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madJaizMunfasil3(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madWajibMuttasil3(verse, currentIndex)) {
        return Colors.green;
      } else if (isHarakat2DetectedInVerse &&
          madSilahQasirah(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madBadal(verse, currentIndex)) {
        return Colors.orange;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 4) {
      if (isHarakat2DetectedInVerse && madLin2(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli(verse, currentIndex)) {
        return Colors.orange;
      } else if (isMadInVerse && madJaizMunfasil(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madWajibMuttasil(verse, currentIndex)) {
        return Colors.green;
      }
    }
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    var bookmark = Provider.of<BookmarkProvider>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Align(
            alignment: Alignment.center,
            child: Container(
              child: Row(
                children: [
                  Text(
                    widget.surah['name'],
                    style: const TextStyle(
                      color: senaryColor, // Set the font color to black
                      fontWeight:
                          FontWeight.bold, // Set the font weight to bold
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        // Toggle between Malay and English translations
                        if (currentTranslationLanguage == "ms_MY") {
                          currentTranslationLanguage = 'en';
                          MyApp.of(context)!.setLocaleV1(const Locale
                              .fromSubtags(
                              languageCode:
                                  'en')); // Toggle between Malaysian and US flags
                          currentFlagAsset =
                              currentFlagAsset = 'assets/images/british.png';
                        } else {
                          currentTranslationLanguage = 'ms_MY';
                          MyApp.of(context)!.setLocaleV1(
                              const Locale.fromSubtags(languageCode: 'ms_MY'));
                          currentFlagAsset = 'assets/images/malaysia.png';
                        }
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
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(
          color: septenaryColor, // Set the color for the icons (back icon and list icon)
        ),
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: primaryColor),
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
            ElevatedButton(
              onPressed: () {
                toggleAllSwitches(!isAllSwitchesOn);
              },
              child: Text(isAllSwitchesOn ? 'Turn all off' : 'Turn all on'),
            ),
            ElevatedButton(
              onPressed: () {
                _showBottomSheet(context);
              },
              child: const Text('Open Bottom Sheet'),
            ),
            ListTile(
              leading: const Icon(
                Icons.bookmarks,
                color: Colors.blue,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Thick Ra',
                    style: TextStyle(color: Colors.black),
                  ),
                  Switch(
                    value: isThickRaDetectedInVerse,
                    onChanged: (value) {
                      setState(() {
                        isThickRaDetectedInVerse = value;
                      });
                    },
                    activeColor: Colors.blue,
                    inactiveThumbColor: Colors.black,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.bookmarks,
                color: Colors.pink,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Qalqalah',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                  Switch(
                    value: isQalqalahInVerse,
                    onChanged: (value) {
                      setState(() {
                        isQalqalahInVerse = value;
                      });
                    },
                    activeColor: Colors.pinkAccent,
                    inactiveThumbColor: Colors.black,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.bookmarks,
                color: Colors.green,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mad 4/5 Harakat',
                    style: TextStyle(
                      color: Colors.black,
                    ),
                  ),
                  Switch(
                    value: isMadInVerse,
                    onChanged: (value) {
                      setState(() {
                        isMadInVerse = value;
                      });
                    },
                    activeColor: Colors.green,
                    inactiveThumbColor: Colors.black,
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.bookmarks,
                color: Colors.orange,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mad 2 Harakat',
                    style: TextStyle(color: Colors.black),
                  ),
                  Switch(
                    value: isHarakat2DetectedInVerse,
                    onChanged: (value) {
                      setState(() {
                        isHarakat2DetectedInVerse = value;
                      });
                    },
                    activeColor: Colors.orange,
                    inactiveThumbColor: Colors.black,
                  ),
                ],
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
          final verseNumber = getArabicVerseNumber(verse['verse']); // Arabic verse number retrieval
          final verseText = '${verse['text']} ${('﴿$verseNumber﴾',)}';

          bool icon = false;
          bool icon2 = false;
          bool icon3 = false;
          bool icon4 = false;
          Color mad2Harakat = Colors.orange;
          Color mad4or5Harakat = Colors.green;
          Color qalqalah = Colors.pink;
          Color thickRa = Colors.blue;
          for (int i = 0; i < verseText.length; i++) {
              if(mad2Harakat == getCharacterColor(verseText[i],verse['text'] as String,i)){
                icon = true;
              }
              if(mad4or5Harakat == getCharacterColor(verseText[i],verse['text'] as String,i)){
                icon2 = true;
              }
                if(qalqalah == getCharacterColor(verseText[i],verse['text'] as String,i)){
                icon3 = true;
              }
              if(thickRa == getCharacterColor(verseText[i],verse['text'] as String,i)){
                icon4 = true;
              }
          }

          // Create Thick Ra IconButton based on the value of 'icon'
          IconButton? mad2HarakatIconButton;
          if (icon) {
            mad2HarakatIconButton = IconButton(
              icon: const Icon(
                Icons.circle,
                color: Colors.orange,
              ),
              onPressed: () {
                // Do something when the IconButton is pressed.
              },
            );
          }

          IconButton? mad4or5HarakatIconButton;
          if (icon2) {
            mad4or5HarakatIconButton = IconButton(
              icon: const Icon(
                Icons.circle,
                color: Colors.green,
              ),
              onPressed: () {
                // Do something when the IconButton is pressed.
              },
            );
          }

          IconButton? qalqalahIconButton;
          if (icon3) {
            qalqalahIconButton = IconButton(
              icon: const Icon(
                Icons.circle,
                color: Colors.pink,
              ),
              onPressed: () {
                // Do something when the IconButton is pressed.
              },
            );
          }

          IconButton? thickRaIconButton;
          if (icon4) {
            thickRaIconButton = IconButton(
              icon: const Icon(
                Icons.circle,
                color: Colors.blue,
              ),
              onPressed: () {
                // Do something when the IconButton is pressed.
              },
            );
          }

          final subtitle = Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionButton.extended(
          label: const Text('Bookmark'),
          backgroundColor: Colors.blue,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => GroupBookmark()),
            );
          },
        ),
        endDrawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: primaryColor),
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
              Row(
                children: [
                  mad2HarakatIconButton ?? const SizedBox(), // Display the IconButton if not null
                  mad4or5HarakatIconButton ?? const SizedBox(), 
                  qalqalahIconButton ?? const SizedBox(), 
                  thickRaIconButton ?? const SizedBox(), 

                  PopupMenuButton<int>(
                    icon: const Icon(
                      Icons.more_horiz, // Use Icons.more_horiz for a horizontal "more" icon
                      color: Colors.black,
                    ),
                    onSelected: (int choice) {
                      if (choice == 0) {
                        toggleBookmark(index, widget.surah['name'], bookmark);
                      } else if (choice == 1) {
                        String translationText =
                            currentTranslationLanguage == 'ms_MY'
                                ? translation1![index].text
                                : translation2![index].text;
                        final shareText = 'Surah: ${widget.surah['name']}'
                            ', Ayat: ${verse['verse']}'
                            '\n${verse['text']}'
                            '\n$translationText';
                        Share.share(shareText);
                      }
                    },
                    itemBuilder: (BuildContext context) {
                      return [
                        PopupMenuItem<int>(
                          value: 0,
                          child: ListTile(
                            leading: bookmarkStatus[index]
                                ? const Icon(
                                    Icons.bookmark,
                                    color: Colors.red,
                                  )
                                : const Icon(
                                    Icons.bookmark,
                                    color: Colors.black,
                                  ),
                            title: const Text('Bookmark'),
                          ),
                        ),
                        const PopupMenuItem<int>(
                          value: 1,
                          child: ListTile(
                            leading: Icon(
                              Icons.share,
                              color: Colors.black,
                            ),
                            title: Text('Share'),
                          ),
                        ),
                      ];
                    },
                  )
                ],
              // ListTile(
              //   leading: const Icon(Icons.bookmarks),
              //   title: GestureDetector(
              //     onTap: () {
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (_) => const NavigationScreen(index: 0),
              //         ),
              //       );
              //     },
              //     child: Text(AppLocalizations.of(context)!.surah_list_hb),
              //   ),
              // ),
              // ListTile(
              //   leading: const Icon(Icons.bookmarks),
              //   title: GestureDetector(
              //     onTap: () {
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (_) => const NavigationScreen(index: 1),
              //         ),
              //       );
              //     },
              //     child: Text(
              //       AppLocalizations.of(context)!.bookmark_page_hb,
              //     ),
              //   ),
              // ),
              ElevatedButton(
                onPressed: () {
                  toggleAllSwitches(!isAllSwitchesOn);
                },
                child: Text(isAllSwitchesOn ? 'Turn all off' : 'Turn all on'),
              ),
              ElevatedButton(
                onPressed: () {
                  _showBottomSheet(context);
                },
                child: Text('Open Bottom Sheet'),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.blue,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Thick Ra',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isThickRaDetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isThickRaDetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.blue,
                      inactiveThumbColor: Colors.black,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.pink,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Qalqalah',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    Switch(
                      value: isQalqalahInVerse,
                      onChanged: (value) {
                        setState(() {
                          isQalqalahInVerse = value;
                        });
                      },
                      activeColor: Colors.pinkAccent,
                      inactiveThumbColor: Colors.black,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.green,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mad 4/5 Harakat',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    Switch(
                      value: isMadInVerse,
                      onChanged: (value) {
                        setState(() {
                          isMadInVerse = value;
                        });
                      },
                      activeColor: Colors.green,
                      inactiveThumbColor: Colors.black,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.orange,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mad 2 Harakat',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isHarakat2DetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isHarakat2DetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.orange,
                      inactiveThumbColor: Colors.black,
                    ),
                  ],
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
                        // Determine which translation to include based on the selected language
                        String translationText =
                            currentTranslationLanguage == 'ms_MY'
                                ? translation1![index].text // Use translation1
                                : translation2![index].text; // Use translation2

                        // Customize the shared text here by formatting it as you desire
                        final shareText = 'Surah: ${widget.surah['name']}'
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
                color: secondaryColor,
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
                            borderRadius: BorderRadius.circular(
                                9), // Set the corner radius
                          ),
                          child: Column(
                            children: [
                              Text(
                                currentTranslationLanguage != 'ms_MY'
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

//bottom Sheet
void _showBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return TajwidList();
    },
  );
}
