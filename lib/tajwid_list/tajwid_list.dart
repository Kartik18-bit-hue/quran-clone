import 'dart:convert' show json;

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
    fontSize: 15,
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
          title: const Text(
            "TAJWID LIST",
            textAlign: TextAlign.start,
            style: TextStyle(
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
                      color: secondaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(27),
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
                                      surahData[index]['name'],
                                      style: textStyle,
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
                      Text(
                        'Explanation: ${selectedSurahData?['explanation']}',
                        style: textStyle,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'harakat: ${selectedSurahData?['harakat']}',
                        style: textStyle,
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: hideOverlay,
                        child: const Text('Close'),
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
