import 'dart:convert' show json;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;


import '../const.dart';

class TajwidList extends StatefulWidget {
  @override
  _TajwidListState createState() => _TajwidListState();
}

class _TajwidListState extends State<TajwidList> {
  List<Map<String, dynamic>> surahData = [];
  bool isOverlayVisible = false;
  Map<String, dynamic>? selectedSurahData;
  

  // Define text styles for consistency
  final TextStyle textStyle = const TextStyle(
    color: Colors.black,
  );

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  Future<void> loadSurahData() async {
    final jsonString =
        await rootBundle.loadString('assets/json/tajwid_list.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      surahData = jsonData.cast<Map<String, dynamic>>();
    });
  }

  





  void showOverlay(Map<String, dynamic> data) {
    setState(() {
      isOverlayVisible = true;
      selectedSurahData = data;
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
        backgroundColor: const Color(0XFF495057),
        appBar: AppBar(
          elevation: 0,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          title: Text(
            AppLocalizations.of(context)!.tajwid_list_title,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: septenaryColor,
              fontSize: 30,
            ),
          ),
        ),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                      3, // Change this to control the number of columns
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
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          children: [
                             TextSpan(
                                text: AppLocalizations.of(context)!.explaination,
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            TextSpan(
                              text: ':\n\n${selectedSurahData?['explanation']}',
                            )
                          ],
                          style: textStyle,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 10),

                      ///todo harakat same like explanation UI
                      Text(
                        'Harakat: ${selectedSurahData?['harakat']}',
                        textAlign: TextAlign.justify,
                        style: textStyle,
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: hideOverlay,
                        child:  Text(AppLocalizations.of(context)!.close),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
enum Language { Malay, English }