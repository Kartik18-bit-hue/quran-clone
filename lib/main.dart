import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/Onboarding.dart';
import 'package:quran_tajweed3/splash_screen.dart';

import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';

import 'bookmark/bookmarked_verse_adapter.dart'; // Import the adapter
import 'hive_manager.dart';
import 'l10n/ms.language.dart';
// Import Hive manager file

Future<void> main() async {
  Hive.initFlutter();
  WidgetsFlutterBinding.ensureInitialized();

  // Register the adapter
  Hive.registerAdapter(BookmarkedVerseAdapter());

  await openHiveBox(); // Call the openHiveBox function
  await Hive.openBox<Map>(
      'surahBox'); // Open the Hive box for storing Surah data
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale("ms_MY");
  //func to change language
  void setLocaleV1(Locale value) {
    setState(() {
      _locale = value;
    });
  }

  Locale getLocale() {
    return _locale;
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<BookmarkProvider>(
            create: (context) => BookmarkProvider())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          AppLocalizations.delegate,
          MsMaterialLocalizations.delegate,
        ],
        locale: _locale,
        supportedLocales: const [
          Locale('ms', 'MY'),
          Locale('en', 'US'),
        ],
        title: 'QURAN TAJWEED',
        theme: ThemeData(
          useMaterial3: true,
          primarySwatch: Colors.blue,
        ),
        home: SplashScreen(),
      ),
    );
  }
}