import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class QalqalahDescription extends StatefulWidget {
  const QalqalahDescription({Key? key}) : super(key: key);

  @override
  State<QalqalahDescription> createState() => _ThickRaDescriptionState();
}

class _ThickRaDescriptionState extends State<QalqalahDescription> {
  String name = '';
  String explanation = '';
  String harakat = '';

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
    List<dynamic> jsonData = jsonDecode(jsonString);

    // Find the data with ID number 23
    Map<String, dynamic>? data =
        jsonData.firstWhere((item) => item['id'] == 22, orElse: () => null);

    if (data != null) {
      // Access the desired value
      setState(() {
        name = data['name'];
        explanation = data['explanation'];
        harakat = data['harakat'];
      });
    }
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
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Name: $name", textAlign: TextAlign.start),
                  Text("Explanation: $explanation", textAlign: TextAlign.start),
                  Text("Harakat: $harakat", textAlign: TextAlign.start),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
