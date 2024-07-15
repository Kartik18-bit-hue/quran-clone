import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode? themeMode;
  var box = GetStorage();

  ThemeProvider() {
    getLocal();
  }

  bool get isDarkMode {
    if (themeMode == ThemeMode.system) {
      final brightness = SchedulerBinding.instance.window.platformBrightness;
      return brightness == Brightness.dark;
    } else {
      return themeMode == ThemeMode.dark;
    }
  }

  Future<void> toggleTheme(bool isOn) async {
    themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    await box.write('dark', isOn);
    notifyListeners();
  }

  Future<void> getLocal() async {
    var bool = await box.read('dark');
    if (bool == null) {
      themeMode = ThemeMode.system;
    } else {
      if (!bool) themeMode = ThemeMode.light;
      if (bool) themeMode = ThemeMode.dark;
    }
    notifyListeners();
  }
}

class QuranThemes {
  static final darkTheme = ThemeData(
    useMaterial3: false,
    primaryTextTheme: GoogleFonts.poppinsTextTheme(),
    primaryColorDark: Colors.grey[800]!,
    primaryColorLight: const Color(0xFF4CAF50), // Soft green color
    indicatorColor: Colors.green,
    primarySwatch: Colors.green,
    dividerColor: Colors.grey[300]!,
    canvasColor: const Color(0xFF808BA1), // Light grey
    focusColor: const Color(0xFF808BA1), // Light grey
    secondaryHeaderColor: Colors.white,
    scaffoldBackgroundColor: const Color(0xFF666666), // Dark grey
    primaryColor: const Color(0xFF67748E), // Dark green color
    iconTheme: const IconThemeData(color: Colors.white),
    colorScheme: ColorScheme.dark(
      primary: const Color(0xFF67748E), // Dark green color
      primaryContainer: const Color(0xFF9FA9D6), // Light blue-grey
      onPrimaryContainer: Colors.white,
      shadow: const Color(0x33505875), // Dark blue-grey
      outline: const Color(0x999FA9D6), // Light blue-grey
      secondaryContainer: const Color(0x999FA9D6), // Light blue-grey
      tertiaryContainer: const Color(0xFF9FA9D6), // Light blue-grey
    ),
    cardColor: const Color(0xffC4C4C4), // Light grey
    textTheme: GoogleFonts.poppinsTextTheme()
        .apply(bodyColor: Colors.white, displayColor: Colors.white),
    textSelectionTheme: const TextSelectionThemeData(selectionColor: Colors.grey),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: const Color(0xFF67748E), // Dark green color
    ),
    bottomAppBarTheme: const BottomAppBarTheme(
      color: const Color(0xFF808BA1), // Light grey
    ),
  );

  static final lightTheme = ThemeData(
    useMaterial3: false,
    primaryTextTheme: GoogleFonts.poppinsTextTheme(),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.greenAccent,
    ),
    primaryColorDark: Colors.grey[800]!,
    primaryColorLight: const Color(0xFFC8E6C9), // Light green color
    canvasColor: Colors.greenAccent,
    focusColor: Colors.black,
    secondaryHeaderColor: Colors.black,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: const Color(0xFF4CAF50), // Soft green color
    colorScheme: ColorScheme.light(
      primary: const Color(0xFF4CAF50), // Soft green color
      primaryContainer: Colors.grey[200]!, // Light grey
      onPrimaryContainer: Colors.black,
      shadow: Colors.grey[300]!, // Light grey
      outline: Colors.grey[500]!, // Medium grey
      secondaryContainer: Colors.grey[400]!, // Medium grey
      tertiaryContainer: Colors.grey[300]!, // Light grey
    ),
    iconTheme: const IconThemeData(color: const Color(0xFF4CAF50)), // Soft green color
    indicatorColor: const Color(0xFF4CAF50), // Soft green color
    primarySwatch: Colors.green,
    dividerColor: Colors.grey[300]!, // Light grey
    cardColor: const Color(0xfff1e1d4), // Light peach
    textTheme: GoogleFonts.poppinsTextTheme()
        .apply(bodyColor: Colors.black, displayColor: Colors.black),
    textSelectionTheme: const TextSelectionThemeData(selectionColor: Colors.grey),
    bottomAppBarTheme: const BottomAppBarTheme(color: Colors.greenAccent),
  );
}
