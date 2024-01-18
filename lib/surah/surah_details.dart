import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/bookmark/bookmarked_verse_model.dart' as model;
import 'package:quran_tajweed3/const.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/hukum_Ra/thickRa_tafkhim.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/hukum_Ra/thickRa_tarqiq.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/idgham/idgham.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/idgham/idgham_bighunnah.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/Qalqalah/akhbar.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/Qalqalah/kubra.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/Qalqalah/sughra.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad2_harakat/madAridh.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad2_harakat/mad_Silah_qasirah.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad2_harakat/mad_asli.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad2_harakat/mad_iwad.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad2_harakat/mad_lin.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Details/mad6Harakat.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/idgham.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/ikhfa_hakiki.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/iqlab.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/mad2_harakat.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/mad45_harakat.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/mad6_harakat.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/qalqalah.dart';
import 'package:quran_tajweed3/tajwid/Tajwid_Function/thick_ra.dart';
import 'package:share/share.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../bookmark/hive_manager.dart';
import '../main.dart';
import '../tajwid/Tajwid_Details/idgham/idgham_bilaGhunnah.dart';
import '../tajwid/Tajwid_Details/ikhfa/ikhfa.dart';
import '../tajwid/Tajwid_Details/iqlab/iqlab.dart';
import '../tajwid/Tajwid_Details/mad2_harakat/mad2Harakat.dart';
import '../tajwid/Tajwid_Details/mad4_5Harakat.dart';
import '../tajwid/Tajwid_Details/Qalqalah/qalqalah.dart';
import '../tajwid/Tajwid_Details/hukum_Ra/thickThinRa.dart';
import 'arabic_numbers.dart';
import 'language_page.dart';
import 'package:audioplayers/audioplayers.dart';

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
  late SharedPreferences _prefs;
  String selectedLevel = ''; // Track the selected level
  bool isConfirmButtonEnabled = false; // Track button status
  int currentlyPlayingIndex = -1;
  List<bool> verseLoadingStates = [];
  final player = AudioPlayer();
  IconData iconData = Icons.volume_up; // Initial icon
  bool isPlaying = false;
  Timer? iconTimer;
  bool isLoading = false;

  //image
  String? imagePath; // Change to nullable
  double imageWidth = 0; // Initialize to 0
  double imageHeight = 0; // Initialize to 0

  //Tajwid Function
  bool isQalqalahInVerse = false;
  bool isThickRaDetectedInVerse = false;
  bool isMadInVerse = false;
  bool isHarakat2DetectedInVerse = false;
  bool isIqlabDetectedInVerse = false;
  bool isIdghamDetectedInVerse = false;
  bool isIkhfaHakikiDetectedInVerse = false;
  bool isHarakat6DetectedInVerse = false;

  bool isAllSwitchesOn = false; //all Tajwid Function
  void toggleAllSwitches(bool value) {
    setState(() {
      isAllSwitchesOn = value;
      isThickRaDetectedInVerse = value;
      isQalqalahInVerse = value;
      isMadInVerse = value;
      isHarakat2DetectedInVerse = value;
      isIqlabDetectedInVerse = value;
      isIdghamDetectedInVerse = value;
      isIkhfaHakikiDetectedInVerse = value;
      isHarakat6DetectedInVerse = value;
    });
  }

  // Add a variable to track the current translation language
  late String currentTranslationLanguage;
  late String currentFlagAsset;
  late String currentLanguageText;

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
    _loadSelectedLevel();
    currentTranslationLanguage = MyApp.of(context)!.getLocale().languageCode;
    print(currentTranslationLanguage);
    if (currentTranslationLanguage == "ms_MY") {
      setState(() {});
      currentFlagAsset = 'assets/images/malaysia.png';
      currentLanguageText = 'Melayu';
    } else {
      setState(() {});
      currentFlagAsset = 'assets/images/british.png';
      currentLanguageText = 'English';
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
    verseLoadingStates = List.filled(verses.length, false);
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
      showSnackbar(AppLocalizations.of(context)!.bookmarkRemoved,
          Colors.red); // Bookmark removed localized string
    } else {
      addBookmark(bookmark);
      bookmarkProvider.update(bookmark, true);
      showSnackbar(AppLocalizations.of(context)!.bookmarkAdded,
          Colors.green); // Bookmark added localized string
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

  Future<void> checkFirstTimeUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool isFirstTimeUser = prefs.getBool('isFirstTimeUser') ?? true;
    if (isFirstTimeUser) {
      _showFirstTimeUserAlertDialog(context);
      prefs.setBool('isFirstTimeUser', true);
    }
  }

  Future<void> _loadSelectedLevel() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedLevel = _prefs.getString('selectedLevel') ?? '';
    });
  }

  Future<void> _saveSelectedLevel(String level) async {
    setState(() {
      selectedLevel = level;
    });
    await _prefs.setString('selectedLevel', level);
  }

  Color getCharacterColor(
      String currentCharacter, String verse, int currentIndex) {
    if (currentIndex >= 1 && currentIndex < verse.length - 1) {
      if (isThickRaDetectedInVerse && raTebal(verse, currentIndex)) {
        return Colors.blue;
      } else if (isQalqalahInVerse && qalqalahSughra(verse, currentIndex)) {
        return Colors.pink;
      }
    }
    if ((currentIndex == 0 ||
        currentIndex == 1 ||
        currentIndex == 2 ||
        currentIndex == 3)) {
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
      } else if (isIkhfaHakikiDetectedInVerse &&
          ikhfaHakiki2(verse, currentIndex)) {
        return Colors.indigo;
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
      } else if (isMadInVerse &&
          madAridhLissukun4Harakat(verse, currentIndex)) {
        return Colors.green;
      } else if (isHarakat2DetectedInVerse && madIwad(verse, currentIndex)) {
        return Colors.orange;
      }
      // else if (isHarakat2DetectedInVerse && madIwad2(verse, currentIndex)) {
      //   return Colors.orange;
      // }
      else if (isHarakat2DetectedInVerse && madLin(verse, currentIndex)) {
        return Colors.orange;
      } else if (isMadInVerse && madLin4Harakat(verse, currentIndex)) {
        return Colors.green;
      } else if (isHarakat2DetectedInVerse && madAsli4(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli5(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat2DetectedInVerse && madAsli6(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat6DetectedInVerse && kalimiMuthaqqal2(verse, currentIndex)) {
        return Colors.lime;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 2) {
      if (isIkhfaHakikiDetectedInVerse && ikhfaHakiki3(verse, currentIndex)) {
        return Colors.indigo;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 3) {
      if (isMadInVerse && madJaizMunfasil2(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madSilahTawilah(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madSilahTawilah2(verse, currentIndex)) {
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
      } else if (isThickRaDetectedInVerse && nipisRa(verse, currentIndex)) {
        return Colors.blue;
      } else if (isIkhfaHakikiDetectedInVerse &&
          ikhfaHakiki(verse, currentIndex)) {
        return Colors.indigo;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 4) {
      if (isMadInVerse && madJaizMunfasil(verse, currentIndex)) {
        return Colors.green;
      } else if (isMadInVerse && madWajibMuttasil(verse, currentIndex)) {
        return Colors.green;
      } else if (isIqlabDetectedInVerse &&
          iqlabCharacter(verse, currentIndex)) {
        return Colors.purple;
      } else if (isIdghamDetectedInVerse &&
          idghamBilaghunnah(verse, currentIndex)) {
        return Colors.yellow;
      } else if (isIdghamDetectedInVerse &&
          idghamBiGhunnah(verse, currentIndex)) {
        return Colors.yellow;
      } else if (isQalqalahInVerse &&
          qalqalahAkbarTengah(verse, currentIndex)) {
        return Colors.pink;
      }
    }

    if (currentIndex >= 1 && currentIndex < verse.length - 5) {
      if (isHarakat2DetectedInVerse && madAsli(verse, currentIndex)) {
        return Colors.orange;
      } else if (isHarakat6DetectedInVerse && kalimiMuthaqqal(verse, currentIndex)) {
        return Colors.lime;
      }
    }
    return Colors.black;
  }

  // Function to get info widget based on choice
  VoidCallback getInfoCallback(int choice, BuildContext context) {
    switch (choice) {
      case 1:
        return () => thickRaTafkhimBottomSheet(context);
      case 2:
        return () => thickRaTarqiqBottomSheet(context);
      case 3:
        return () => iqlabBottomSheet(context);
      case 4:
        return () => ikhfaBottomSheet(context);
      case 5:
        return () => idghamBiGhunnahBottomSheet(context);
      case 6:
        return () => idghamBilaGhunnahBottomSheet(context);
      case 7:
        return () => qalqalahSughraBottomSheet(context);
      case 8:
        return () => qalqalahKubraBottomSheet(context);
      case 9:
        return () => qalqalahAkhbarBottomSheet(context);
      case 10:
        return () => madAsliBottomSheet(context);
      case 11:
        return () => madIwadBottomSheet(context);
      case 12:
        return () => madLinBottomSheet(context);
      case 13:
        return () => madSilahQasirahBottomSheet(context);
      case 14:
        return () => madAridhBottomSheet(context);
      default:
        return () {}; // Default case, an empty function
    }
  }

  String selectedLevel2(String level) {
    if (level == "Beginner" || level == "Pemula") {
      return AppLocalizations.of(context)!.beginnerLevel;
    } else if (level == "Intermediate" || level == "Sederhana") {
      return AppLocalizations.of(context)!.intermediateLevel;
    } else {
      return AppLocalizations.of(context)!.expertLevel;
    }
  }

  void _showFirstTimeUserAlertDialog(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                AppLocalizations.of(context)!.selectTajweedLevel,
                style: const TextStyle(fontSize: 14),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: selectedLevel2(selectedLevel) ==
                              AppLocalizations.of(context)!.beginnerLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel =
                            AppLocalizations.of(context)!.beginnerLevel;
                        isConfirmButtonEnabled = true;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        Text(
                          AppLocalizations.of(context)!.beginnerLevel,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: selectedLevel2(selectedLevel) ==
                              AppLocalizations.of(context)!.intermediateLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel =
                            AppLocalizations.of(context)!.intermediateLevel;
                        isConfirmButtonEnabled = true;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        Text(
                          AppLocalizations.of(context)!.intermediateLevel,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: selectedLevel2(selectedLevel) ==
                              AppLocalizations.of(context)!.expertLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel =
                            AppLocalizations.of(context)!.expertLevel;
                        isConfirmButtonEnabled = true;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        Text(
                          AppLocalizations.of(context)!.expertLevel,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  ElevatedButton(
                    onPressed: () {
                      _saveSelectedLevel(selectedLevel);
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      AppLocalizations.of(context)!.confirm,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  //audio
  Future<void> playAudio(int verseNumber, int index) async {
    try {
      setState(() {
        isLoading = true; // Set isLoading to true when starting audio playback
        verseLoadingStates[index] =
            true; // Set loading state to true for the specific verse
      });

      await player.play(UrlSource(
          "https://cdn.islamic.network/quran/audio/128/ar.alafasy/$verseNumber.mp3"));
      setState(() {
        isPlaying = true;
        iconData = Icons.stop; // Change icon to stop when audio is playing
        verseLoadingStates[index] =
            false; // Set loading state to false when audio playback starts
      });

      // Get the duration of the audio
      Duration? audioDuration = await player.getDuration();

      // Set a timer to revert the icon back to the speaker after audio duration (or a reasonable duration)
      iconTimer = Timer(audioDuration!, () {
        if (mounted) {
          setState(() {
            isPlaying = false;
            verseLoadingStates[index] = false;
            // Change icon back to speaker only for the specific index
            if (index == currentlyPlayingIndex) {
              iconData = Icons.volume_up;
            }
            isLoading =
                false; // Set isLoading to false when audio playback ends
          });
        }
      });
    } catch (error) {
      print('Error playing audio: $error');
      // Handle the error, e.g., display a message to the user
      setState(() {
        isLoading = false; // Set isLoading to false in case of an error
        verseLoadingStates[index] =
            false; // Reset loading state in case of an error
      });
    }
  }

  Future<void> stopAudio() async {
    await player.stop();
    setState(() {
      isPlaying = false;
      iconData =
          Icons.volume_up; // Change icon back to speaker when audio stops
    });
    iconTimer?.cancel(); // Cancel the timer when audio is manually stopped
  }

  @override
  void dispose() {
    player.dispose(); // Release resources when the widget is disposed
    iconTimer?.cancel(); // Cancel the timer when disposing the widget
    super.dispose();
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
                      color: secondaryColor, // Set the font color to black
                      fontWeight:
                          FontWeight.bold, // Set the font weight to bold
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(flex: 5),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        // Toggle between Malay and English translations
                        if (currentTranslationLanguage == "ms_MY") {
                          currentTranslationLanguage = 'en';
                          MyApp.of(context)!.setLocaleV1(
                              const Locale.fromSubtags(languageCode: 'en'));
                          currentFlagAsset = 'assets/images/british.png';
                          currentLanguageText =
                              'English'; // Text to display when 'british.png' is clicked\
                        } else {
                          currentTranslationLanguage = 'ms_MY';
                          MyApp.of(context)!.setLocaleV1(
                              const Locale.fromSubtags(languageCode: 'ms_MY'));
                          currentFlagAsset = 'assets/images/malaysia.png';
                          currentLanguageText =
                              'Melayu'; // Text to display when 'malaysia.png' is clicked
                        }
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          currentFlagAsset,
                          width: 25, // Adjust the width as needed
                          height: 25, // Adjust the height as needed
                        ),
                        Text(
                          currentLanguageText,
                          style: const TextStyle(
                            fontSize: 12, // Adjust the font size
                            // fontWeight: FontWeight.bold, // Adjust the font weight
                            color: Colors.white, // Change text color
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      _showFirstTimeUserAlertDialog(context);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.settings,
                          color: Colors.white,
                          size: 25,
                        ),
                        Text(
                          selectedLevel2(selectedLevel),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          backgroundColor: primaryColor,
          iconTheme: const IconThemeData(
            color:
                secondaryColor, // Set the color for the icons (back icon and list icon)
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
                      color: senaryColor,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     ElevatedButton(
              //       onPressed: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(builder: (_) => TajwidList()),
              //         );
              //       },
              //       style: ButtonStyle(
              //         shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              //           RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(0.0),
              //             side: const BorderSide(color: Colors.black),
              //           ),
              //         ),
              //         backgroundColor:
              //             MaterialStateProperty.all<Color>(Colors.white),
              //       ),
              //       child: Text(
              //         AppLocalizations.of(context)!.tajweedNote,
              //         style: TextStyle(color: Colors.black),
              //       ),
              //     ),
              //     ElevatedButton(
              //       onPressed: () {
              //         Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //               builder: (_) => const GroupBookmark()),
              //         );
              //       },
              //       style: ButtonStyle(
              //         shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              //           RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(0.0),
              //             side: const BorderSide(color: Colors.black),
              //           ),
              //         ),
              //         backgroundColor:
              //             MaterialStateProperty.all<Color>(Colors.white),
              //       ),
              //       child: Text(
              //         AppLocalizations.of(context)!.bookmarkList,
              //         style: TextStyle(color: Colors.black),
              //       ),
              //     ),
              //   ],
              // ),
              SwitchListTile(
                title: Text(
                  isAllSwitchesOn
                      ? AppLocalizations.of(context)!.allTajweed
                      : AppLocalizations.of(context)!.allTajweed,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                value: isAllSwitchesOn,
                onChanged: (value) {
                  toggleAllSwitches(!isAllSwitchesOn);
                },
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
                      'Hukum Ra ',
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
                  color: Colors.indigo,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Ikhfa Haqiqi ',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isIkhfaHakikiDetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isIkhfaHakikiDetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.indigo,
                      inactiveThumbColor: Colors.black,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.bookmarks,
                  color: Colors.purple,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Iqlab',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isIqlabDetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isIqlabDetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.purple,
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
                  color: Colors.yellow,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Idgham  ',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isIdghamDetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isIdghamDetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.yellow,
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
                  color: Colors.lime,
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Mad 6 Harakat',
                      style: TextStyle(color: Colors.black),
                    ),
                    Switch(
                      value: isHarakat6DetectedInVerse,
                      onChanged: (value) {
                        setState(() {
                          isHarakat6DetectedInVerse = value;
                        });
                      },
                      activeColor: Colors.lime,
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

            bool iconMad2Harakat = false;
            bool iconMad4or5Harakat = false;
            bool iconMad6Harakat = false;
            bool iconQalqalah = false;
            bool iconThickRa = false;
            bool iconIqlab = false;
            bool iconIkhfaq = false;
            bool iconIdgham = false;
            bool iconPopupMenu = false;

            Color mad2Harakat = Colors.orange;
            Color mad4or5Harakat = Colors.green;
            Color mad6Harakat = Colors.lime;
            Color qalqalah = Colors.pink;
            Color thickRa = Colors.blue;
            Color iqlab = Colors.purple;
            Color ikhfaq = Colors.indigo;
            Color idgham = Colors.yellow;
            

            for (int i = 0; i < verseText.length; i++) {
              if (mad2Harakat ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconMad2Harakat = true;
                iconPopupMenu = true;
              }
              if (mad4or5Harakat ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconMad4or5Harakat = true;
                iconPopupMenu = true;
              }
              if (qalqalah ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconQalqalah = true;
                iconPopupMenu = true;
              }
              if (thickRa ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconThickRa = true;
                iconPopupMenu = true;
              }
              if (iqlab ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconIqlab = true;
                iconPopupMenu = true;
              }
              if (ikhfaq ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconIkhfaq = true;
                iconPopupMenu = true;
              }
              if (idgham ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconIdgham = true;
                iconPopupMenu = true;
              }
              if (mad6Harakat ==
                  getCharacterColor(verseText[i], verse['text'] as String, i)) {
                iconMad6Harakat = true;
                iconPopupMenu = true;
              }
            }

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
                    Visibility(
                      visible: iconPopupMenu,
                      child: PopupMenuButton<int>(
                        icon: const Icon(
                          Icons.info,
                          color: Colors.black,
                        ),
                        onSelected: (int choice) {
                          if (choice == 1) {
                            mad2HarakatBottomSheet(context);
                          } else if (choice == 2) {
                            mad4_5HarakatBottomSheet(context);
                          } else if (choice == 3) {
                            iqlabBottomSheet(context);
                          } else if (choice == 4) {
                            qalqalahBottomSheet(context);
                          } else if (choice == 5) {
                            thickRaBottomSheet(context);
                          } else if (choice == 6) {
                            idghamBottomSheet(context);
                          } else if (choice == 7) {
                            ikhfaBottomSheet(context);
                          } else if (choice == 8) {
                            mad6HarakatBottomSheet(context);
                          }
                        },
                        itemBuilder: (BuildContext context) {
                          return [
                            
                            if (iconMad2Harakat)
                              const PopupMenuItem<int>(
                                value: 1,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.orange,
                                  ),
                                  title: Text('Mad 2 Harakat'),
                                ),
                              ),
                            if (iconMad4or5Harakat)
                              const PopupMenuItem<int>(
                                value: 2,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.green,
                                  ),
                                  title: Text('Mad 4/5 Harakat'),
                                ),
                              ),
                            if (iconIqlab)
                              const PopupMenuItem<int>(
                                value: 3,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.purple,
                                  ),
                                  title: Text('Iqlab'),
                                ),
                              ),
                            if (iconQalqalah)
                              const PopupMenuItem<int>(
                                value: 4,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.red,
                                  ),
                                  title: Text('Qalqalah'),
                                ),
                              ),
                            if (iconThickRa)
                              const PopupMenuItem<int>(
                                value: 5,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.blue,
                                  ),
                                  title: Text('Hukum Ra'),
                                ),
                              ),
                            if (iconIdgham)
                              const PopupMenuItem<int>(
                                value: 6,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.yellow,
                                  ),
                                  title: Text('Idgham'),
                                ),
                              ),
                            if (iconIkhfaq)
                              const PopupMenuItem<int>(
                                value: 7,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.indigo,
                                  ),
                                  title: Text('Ikhfa Haqiqi'),
                                ),
                              ),
                              if (iconMad6Harakat)
                              const PopupMenuItem<int>(
                                value: 8,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.circle,
                                    color: Colors.lime,
                                  ),
                                  title: Text('Mad 6 Harakat'),
                                ),
                              ),
                          ]
                              // ignore: unnecessary_null_comparison
                              .where((item) => item != null)
                              .toList(); // Exclude null items
                        },
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {
                        // detectIconButton(
                        //     true); // Call the function to detect the icon button press
                        toggleBookmark(index, widget.surah['name'], bookmark);
                      },
                      child: Icon(
                        Icons.bookmark,
                        color:
                            bookmarkStatus[index] ? Colors.red : Colors.black,
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () {
                        String translationText =
                            currentTranslationLanguage == 'ms_MY'
                                ? translation1![index].text
                                : translation2![index].text;
                        final shareText = 'Surah: ${widget.surah['name']}'
                            ', Ayat: ${verse['verse']}'
                            '\n${verse['text']}'
                            '\n$translationText';
                        Share.share(shareText);
                      },
                      child: const Icon(
                        Icons.share,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 15),
                    GestureDetector(
                      onTap: () async {
                        final response = await http.get(Uri.parse(
                            "https://api.alquran.cloud/v1/ayah/${verse['id']}:${verse['verse']}/en.asad"));

                        if (response.statusCode == 200) {
                          final jsonResponse = json.decode(response.body);
                          int ayatNumber = jsonResponse['data']['number'];

                          if (!isPlaying) {
                            // Start playing audio for the specific verse
                            await playAudio(ayatNumber, index);
                            setState(() {
                              currentlyPlayingIndex =
                                  index; // Set currentlyPlayingIndex to the index of the playing audio
                            });
                          } else {
                            // Stop playing audio
                            await stopAudio();
                            setState(() {
                              currentlyPlayingIndex =
                                  -1; // Reset currentlyPlayingIndex when audio stops
                            });
                          }
                        } else {
                          // Handle API error or other conditions
                          print('Failed to fetch data from the API');
                        }
                      },
                      child: Stack(
                        children: [
                          Icon(
                            currentlyPlayingIndex == index && isPlaying
                                ? Icons.stop
                                : Icons.volume_up,
                            color: Colors.black,
                          ),
                          if (verseLoadingStates[index] && isLoading == true)
                            Positioned.fill(
                              child: Container(
                                color: Colors.white,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.black), // Change the color here
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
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
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Color characterColor =
                                              getCharacterColor(
                                            verseText[i],
                                            verse['text'] as String,
                                            i,
                                          );
                                          VoidCallback infoCallback;
                                          
                                          //Hukum Ra
                                          if (characterColor == Colors.blue &&
                                              raTebal(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(1, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.blue &&
                                              nipisRa(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(2, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Iqlab
                                          if (characterColor == Colors.purple &&
                                              iqlabCharacter(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(3, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Ikhfa
                                          if (characterColor == Colors.indigo) {
                                            infoCallback =
                                                getInfoCallback(4, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Idgham
                                          if (characterColor == Colors.yellow &&
                                              idghamBiGhunnah(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(5, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.yellow &&
                                              idghamBilaghunnah(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(6, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Qalqalah
                                          if (characterColor == Colors.pink &&
                                              qalqalahSughra(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(7, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.pink &&
                                              qalqalahKubra(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(8, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.pink &&
                                              qalqalahAkbar(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(9, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.pink &&
                                              qalqalahAkbarTengah(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(9, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Mad 2 Harakat
                                          if (characterColor == Colors.orange &&
                                              madAsli(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAsli2(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAsli3(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAsli4(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAsli5(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAsli6(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(10, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madIwad(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(11, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madLin(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(12, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madSilahQasirah(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(13, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madSilahQasirah2(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(13, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                          if (characterColor == Colors.orange &&
                                              madAridhLissukun(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(14, context);
                                            infoCallback(); // Invoke the callback
                                          }

                                          //Mad 4/5/6 Harakat
                                          if (characterColor == Colors.green &&
                                              madLin4Harakat(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(12, context);
                                            infoCallback(); // Invoke the callback
                                          }                                       
                                          if (characterColor == Colors.green &&
                                              madAridhLissukun4Harakat(
                                                  verse['text'] as String, i)) {
                                            infoCallback =
                                                getInfoCallback(14, context);
                                            infoCallback(); // Invoke the callback
                                          }
                                        },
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
                            borderRadius: BorderRadius.circular(
                                10), // Adjust the radius as needed
                            boxShadow: [
                              BoxShadow(
                                color: septenaryColor.withOpacity(0.6),
                                spreadRadius: 4.5,
                                blurRadius: 3,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                currentTranslationLanguage != 'ms_MY'
                                    ? translation1![index].text
                                    : translation2![index].text,
                                textAlign: TextAlign
                                    .center, // Align the text at the center
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: senaryColor,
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

//bottom Sheet (Ra fathah)
void thickRaBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: thick_Ra(),
        ),
      );
    },
  );
}

//bottom Sheet (Ra fathah)
void thickRaTafkhimBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: thickRa_tafkhim(),
        ),
      );
    },
  );
}

//bottom Sheet (Ra kasrah)
void thickRaTarqiqBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: thickRa_tarqiq(),
        ),
      );
    },
  );
}

//bottom Sheet
void qalqalahBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: qalqalah(),
        ),
      );
    },
  );
}

//bottom Sheet
void qalqalahSughraBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: sughra(),
        ),
      );
    },
  );
}

//bottom Sheet
void qalqalahKubraBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: kubra(),
        ),
      );
    },
  );
}

//bottom Sheet
void qalqalahAkhbarBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: akhbar(),
        ),
      );
    },
  );
}

//bottom Sheet
void mad4_5HarakatBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad4_5Harakat(),
        ),
      );
    },
  );
}

//bottom Sheet
void iqlabBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: iqlabBottom(),
        ),
      );
    },
  );
}

//bottom Sheet
void ikhfaBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: ikhfa(),
        ),
      );
    },
  );
}

void idghamBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: idgham(),
        ),
      );
    },
  );
}

void idghamBiGhunnahBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: idgham_bighunnah(),
        ),
      );
    },
  );
}

void idghamBilaGhunnahBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: idgham_bilaGhunnah(),
        ),
      );
    },
  );
}

//bottom Sheet
void mad2HarakatBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad2Harakat(),
        ),
      );
    },
  );
}

//bottom Sheet
void madAsliBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad_Asli(),
        ),
      );
    },
  );
}

//bottom Sheet
void madIwadBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad_iwad(),
        ),
      );
    },
  );
}

//bottom Sheet
void madLinBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad_Lin(),
        ),
      );
    },
  );
}

//bottom Sheet
void madSilahQasirahBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: madSilah_Qasirah(),
        ),
      );
    },
  );
}

//bottom Sheet
void madAridhBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: madAridhLilSukun(),
        ),
      );
    },
  );
}

//bottom Sheet
void mad6HarakatBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Ensure it's scrollable
    builder: (BuildContext context) {
      return ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30), // Adjust the radius as needed
          topRight: Radius.circular(30),
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height /
              1.5, // Set half of the screen height
          child: mad6Harakat(),
        ),
      );
    },
  );
}
