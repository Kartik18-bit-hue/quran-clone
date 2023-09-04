import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'surah/surah_list.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox<Map>(
      'surahBox'); // Open the Hive box for storing Surah data
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QURAN TAJWEED',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QURAN TAJWEED'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SurahListScreen(),
              ),
            );
          },
          child: const Text('View all Surah'),
        ),
      ),
    );
  }
}
