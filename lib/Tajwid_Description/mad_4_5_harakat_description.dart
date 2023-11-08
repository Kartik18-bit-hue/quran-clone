import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Mad4_5HarakatDescription extends StatefulWidget {
  const Mad4_5HarakatDescription({Key? key}) : super(key: key);

  @override
  State<Mad4_5HarakatDescription> createState() => _ThickRaDescriptionState();
}

class _ThickRaDescriptionState extends State<Mad4_5HarakatDescription> {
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

    List filteredData =
        allData.where((item) => [11, 12, 13, 21].contains(item['id'])).toList();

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
