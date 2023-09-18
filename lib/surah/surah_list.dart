import 'dart:convert' show json;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:string_similarity/string_similarity.dart';

import 'surah_details.dart';

class SurahListScreen extends StatefulWidget {
  const SurahListScreen({super.key});

  @override
  _SurahListScreenState createState() => _SurahListScreenState();
}

class _SurahListScreenState extends State<SurahListScreen> {
  List<Map<String, dynamic>> surahData = [];
  List<Map<String, dynamic>> filteredSurahData = [];

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  Future<void> loadSurahData() async {
    final jsonString = await rootBundle.loadString('assets/json/surahs.json');
    final List<dynamic> jsonData = json.decode(jsonString);
    setState(() {
      surahData = jsonData.cast<Map<String, dynamic>>();
      filteredSurahData = surahData; // Initialize filtered data
    });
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Surah List'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _filterSurahs,
              decoration: const InputDecoration(
                labelText: 'Search Surah',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSurahData.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(filteredSurahData[index]['name']),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SurahDetailsScreen(
                          surah: filteredSurahData[index],
                          verseIndex: 0,
                          surahIndex: index + 1,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
