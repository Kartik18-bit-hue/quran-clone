import 'package:flutter/material.dart';

class SurahDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> surah;

  SurahDetailsScreen(this.surah);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(surah['name']),
      ),
      body: ListView.builder(
        itemCount: surah['verses'].length,
        itemBuilder: (BuildContext context, int index) {
          final verse = surah['verses'][index];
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
                    child: Text(
                      verse['text'],
                      textAlign: TextAlign.right, // Align text to the right
                      style: const TextStyle(
                        fontSize: 25,
                        fontFamily: 'MeQuran2', // Replace font family name
                      ),
                    ),
                  ),
                ),
                subtitle: Align(
                  alignment:
                      Alignment.centerRight, // Align verse number to the right
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Verse ${verse['verse']}',
                      textAlign: TextAlign
                          .right, // Align verse number text to the right
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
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
