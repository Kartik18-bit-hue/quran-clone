import 'dart:convert' show json;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:string_similarity/string_similarity.dart';

import '../../const.dart';
import '../../main.dart';
import 'surah_details.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});

  @override
  _SurahListScreenState createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  List<Map<String, dynamic>> surahData = [];
  List<Map<String, dynamic>> filteredSurahData = [];
  List<Map<String, dynamic>> surahId = [];
  late SharedPreferences _prefs;
  String selectedLevel = ''; // Track the selected level
  bool isConfirmButtonEnabled = false; // Track button status

  @override
  void initState() {
    super.initState();
    checkFirstTimeUser();
    loadSurahData();
    _loadSelectedLevel();
  }

  Future<void> checkFirstTimeUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool isFirstTimeUser = prefs.getBool('isFirstTimeUser') ?? true;
    if (isFirstTimeUser) {
      _showFirstTimeUserAlertDialog(context);
      prefs.setBool('isFirstTimeUser', false);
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
                      backgroundColor: selectedLevel ==
                              AppLocalizations.of(context)!.beginnerLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel = AppLocalizations.of(context)!.beginnerLevel;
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
                      backgroundColor: selectedLevel ==
                              AppLocalizations.of(context)!.intermediateLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel = AppLocalizations.of(context)!.intermediateLevel;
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
                      backgroundColor: selectedLevel ==
                              AppLocalizations.of(context)!.expertLevel
                          ? Colors.green
                          : Colors.blue,
                    ),
                    onPressed: () {
                      setState(() {
                        selectedLevel = AppLocalizations.of(context)!.expertLevel;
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
                    onPressed: isConfirmButtonEnabled
                        ? () {
                            _saveSelectedLevel(selectedLevel);
                            Navigator.of(context).pop();
                          }
                        : null,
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

  String currentLanguage = "malay";

  Future<void> loadSurahData() async {
    final jsonString = await rootBundle.loadString('assets/json/surahs.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      surahData = jsonData.cast<Map<String, dynamic>>();
      filteredSurahData = surahData; // Initialize filtered data
    });
  }

  String getExplanation(BuildContext context, Map<String, dynamic>? surahData) {
    final lang = AppLocalizations.of(context)!.explanationLang;
    return Intl.message(
      '${surahData?[lang]}',
      args: [lang],
      name: 'getExplanation',
      locale: Localizations.localeOf(context).toString(),
    );
  }

  void _filterSurahs(String query) {
    setState(() {
      filteredSurahData = surahData.where((surah) {
        final surahName = surah['name'].toString().toLowerCase();
        return surahName.contains(query.toLowerCase());
      }).toList();
    });

    if (filteredSurahData.isEmpty) {
      ///do ai search here
      List<Map<String, dynamic>> list = surahData.toList();
      setState(() {
        filteredSurahData = getSuggestions(query, list);
      });
    }
    print(filteredSurahData);
  }

  List<Map<String, dynamic>> getSuggestions(
      String query, List<Map<String, dynamic>> surahList) {
    final List<Map<String, dynamic>> suggestions = [];

    for (var data in surahList) {
      final double similarity = data['name']
          .toString()
          .toLowerCase()
          .similarityTo(query
              .toLowerCase()); // Calculate similarity using Jaccard similarity.
      if (similarity >= 0.3) {
        // Adjust the threshold based on desired similarity score.
        suggestions.add(data);
      }
    }

    return suggestions;
  }

  TextEditingController _textEditingController = TextEditingController();

  void resetSurahList() {
    _textEditingController.clear(); // Clear text field
    setState(() {
      filteredSurahData = surahData.toList(); // Reset filtered list to initial state
    });
  }

  @override
  Widget build(BuildContext context) {
    var locale = MyApp.of(context)!.getLocale().languageCode;
    return SafeArea(
      child: Scaffold(
        backgroundColor: primaryColor,
        appBar: AppBar(
          elevation: 0,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          title: const Text(
            "QURAN",
            textAlign: TextAlign.start,
            style: TextStyle(
                color: senaryColor, fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _textEditingController,
                onChanged: _filterSurahs,
                style: const TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: secondaryColor,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(27),
                  ),
                  hintText: AppLocalizations.of(context)!.search,
                  hintStyle: const TextStyle(
                    fontSize: 19.0,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 25,
                    ),
                  ),
                  suffixIcon: _textEditingController.text.isNotEmpty
                      ? GestureDetector(
                          onTap: () {
                            _textEditingController.clear();
                            resetSurahList(); // Call the method to reset the SurahListScreen
                          },
                          child: Container(
                            padding: const EdgeInsets.only(right: 20),
                            child: Image.asset(
                              "assets/images/clear_icon.png",
                              scale: 13.0, // Specify the scale here (adjust as needed)
                            ),
                          ),
                        )
                      : null, // Set suffixIcon to null when no text is present
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredSurahData.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4.0, horizontal: 8),
                    child: Card(
                      elevation: 10,
                      color: secondaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        title: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 15, 0, 6),
                                    child: Text(
                                      filteredSurahData[index]['name'],
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          0, 0, 0, 12),
                                      child: Text(
                                        (locale == 'ms_MY')
                                            ? filteredSurahData[index]['malay']
                                            : filteredSurahData[index]
                                                ['english'],
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Colors.black,
                                        ),
                                      )),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Positioned(
                                  child: Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 12, 0, 0),
                                    child: Text(
                                      filteredSurahData[index]['arabic'],
                                      style: const TextStyle(
                                        fontFamily: 'MeQuran',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 30,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 2,
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                const Image(
                                  width: 55, // Adjust as needed.
                                  height: 70, // Adjust as needed.
                                  image: AssetImage(
                                      'assets/images/star_symbol.png'), // Provide the image path.
                                ),
                                Text(
                                  filteredSurahData[index]['arab no']
                                      .toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        onTap: () async {
                          var newLocale = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SurahDetailsScreen(
                                  surah: filteredSurahData[index],
                                  verseIndex: 0,
                                  surahIndex: index + 1,
                                  surahId: filteredSurahData[index]['id']),
                            ),
                          );
                          if (newLocale == null) {
                            setState(() {});
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
