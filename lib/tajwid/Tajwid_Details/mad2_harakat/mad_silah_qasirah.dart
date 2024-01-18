import 'dart:convert' show json;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

import '../../../const.dart';

class madSilah_Qasirah extends StatefulWidget {
  @override
  _madSilah_QasirahState createState() => _madSilah_QasirahState();
}

class _madSilah_QasirahState extends State<madSilah_Qasirah> {
  List<Map<String, dynamic>> surahData = [];
  bool isOverlayVisible = false;
  Map<String, dynamic>? selectedSurahData;

  // Define text styles for consistency
  final TextStyle textStyle = const TextStyle(
    color: Colors.black,
  );

  String currentTranslationLanguage = "malay"; // Default language

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  String? imagePath; // Change to nullable
  double imageWidth = 0; // Initialize to 0
  double imageHeight = 0; // Initialize to 0

  Future<void> loadSurahData() async {
    final jsonString =
        await rootBundle.loadString('assets/json/tajwid_list2.json');
    final List<dynamic> jsonData = json.decode(jsonString);

    // Filter the list to include only the desired IDs (25, 26, 27)
    final desiredIds = [20];
    surahData = jsonData.cast<Map<String, dynamic>>().where((data) {
      return desiredIds.contains(data['id']);
    }).toList();

    setState(() {});
  }

  String getExplanation(BuildContext context, Map<String, dynamic>? surahData) {
    final lang = AppLocalizations.of(context)!.explanationLang;
    return Intl.message(
      ' :\n\n${surahData?[lang]}',
      args: [lang],
      name: 'getExplanation',
      desc: 'Get explanation text based on the selected language.',
      locale: Localizations.localeOf(context).toString(),
    );
  }

  void showOverlay(Map<String, dynamic> data) {
    setState(() {
      isOverlayVisible = true;
      selectedSurahData = data;

      // Set the image properties here based on the selected data
      imagePath = data['image']['path'];
      imageWidth = data['image']['width'].toDouble();
      imageHeight = data['image']['height'].toDouble();
    });
  }

  void hideOverlay() {
    setState(() {
      isOverlayVisible = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: septenaryColor,
        appBar: AppBar(
          backgroundColor: septenaryColor,
          leading: isOverlayVisible
              ? IconButton(
                  icon: Icon(Icons.arrow_back_rounded),
                  onPressed: () {
                    hideOverlay();
                  },
                )
              : null,
              actions: [
                Container(
                  padding: EdgeInsets.all(8),
                  child: IconButton(
                    icon: Icon(Icons.close, color: Colors.black), // Icon on the right side
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],

          title: Text(
            AppLocalizations.of(context)!.madSilahQasirah_title,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 23,
              fontWeight: FontWeight.bold, // Set font weight to bold
            ),
          ),
        ),
        body: Stack(
          children: [
            // Add Opacity widget here to control background opacity
            Opacity(
              opacity:
                  isOverlayVisible ? 0.5 : 1.0, // Adjust the opacity as needed
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:
                        2, // Change this to control the number of columns
                  ),
                  itemCount: surahData.length,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () => showOverlay(surahData[index]),
                      child: Card(
                        elevation: 10,
                        color: secondaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(27),
                        ),
                        child: Center(
                          child: AutoSizeText(
                            surahData[index]['name'],
                            style: textStyle,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            if (isOverlayVisible)
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 5,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    // Wrap your content in a SingleChildScrollView widget
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppLocalizations.of(context)!.example,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              WidgetSpan(
                                child: Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.brown.withOpacity(0.5),
                                        blurRadius: 5,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        imagePath!,
                                        width: imageWidth,
                                        height: imageHeight,
                                        fit: BoxFit.contain,
                                      ),
                                      Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 4),
                                        decoration: const BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                              color: Colors.brown,
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${selectedSurahData?['exampleAyat']}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              WidgetSpan(
                                child: Container(
                                  margin: const EdgeInsets.only(top: 4),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors.yellow,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            style: textStyle,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    AppLocalizations.of(context)!.explaination,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text:
                                    getExplanation(context, selectedSurahData),
                              ),
                            ],
                            style: textStyle,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 10),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppLocalizations.of(context)!.harakat,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              WidgetSpan(
                                child: Text(
                                  ' : ${selectedSurahData?['harakat']}',
                                  style: textStyle,
                                ),
                              ),
                              WidgetSpan(
                                child: Container(
                                  margin: const EdgeInsets.only(
                                      top: 4), // Adjust the margin as needed
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors
                                            .yellow, // You can change this to the desired color
                                        width:
                                            2, // You can change this to the desired line width
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            style: textStyle,
                          ),
                          textAlign: TextAlign.justify,
                        ),                       
                      ],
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
