import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Mad2HarakatDescription extends StatefulWidget {
  const Mad2HarakatDescription({Key? key}) : super(key: key);

  @override
  State<Mad2HarakatDescription> createState() => _ThickRaDescriptionState();
}

class _ThickRaDescriptionState extends State<Mad2HarakatDescription> {
  List<dynamic> jsonData = [];

  @override
  void initState() {
    super.initState();
    loadJsonData();
  }

  Future<void> loadJsonData() async {
    // Read the JSON file
    String jsonString =
        await rootBundle.loadString('assets/json/tajwid_list.json');

    // Parse the JSON data
    List<dynamic> allData = jsonDecode(jsonString);

    // Filter the data with IDs 2, 14, 15, and 20
    List filteredData =
        allData.where((item) => [2, 14, 15, 20].contains(item['id'])).toList();

    setState(() {
      jsonData = filteredData;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/PlainBackground.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView.builder(
          itemCount: jsonData.length,
          itemBuilder: (context, index) {
            Map<String, dynamic> item = jsonData[index];
            String name = item['name'];
            String explanation = item['explanation'];
            String harakat = item['harakat'];

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("Name: $name", textAlign: TextAlign.start),
                    Text("Explanation: $explanation",
                        textAlign: TextAlign.start),
                    Text("Harakat: $harakat", textAlign: TextAlign.start),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
