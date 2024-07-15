import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/provider/theme_provider.dart';

//sequence note in as reference  primary, secondary, tertiary, quaternary, quinary, senary, septenary, octonary, nonary, and denary.

const primaryColor = Color(0xff9c6644); //BackgroundColor: Light Brown
const secondaryColor = Colors.white; //  Card Color list of surah
const tertiaryColor = Color.fromARGB(255, 241, 183, 147); //Light2 Brown
const quaternaryColor = Colors.blue; // Blue
const quinaryColor = Color(0XFF191919); // Dark Grey
const senaryColor = Colors.black; // Black
const septenaryColor =Color.fromARGB(255, 247, 167, 118); //Light Brown

// Note Color
// might change if we add more code
// always put 0xff in small letter
// Surah List
// 1. Background Color Line : 96
// 2. Search Bar Background Line : 118 (fill Color)

// Surah Detail
// 1. Card background Quran Line : 598 (Card Color)
// Deep Brown      : Color(0xff9c6644);
// Half Dark Brown : Color(0xffA47A69);
// light Brown     : Color(0xffC9A479);
// List of Surah Background Color(0xffE9E0D8);

String getPlatform(double width) {
  if (width < 800) {
    return 'mobile';
  } else if (width < 1200) {
    return 'tablet';
  } else {
    return 'web';
  }
}

const appRole = 'premiumBM';
const String currency = 'RM';
const String stripeCurrency = 'MYR';
const int deBouncerDuration = 500;
const mainLang = Locale("ms_MY");
const int mainLangId = 3;
const privacyPolicy =
    'https://www.freeprivacypolicy.com/live/56c57c16-74d0-41e8-a8a7-108e2a7294a0';


getLangLocale(BuildContext context) {
  final Locale appLocale = Localizations.localeOf(context);
  switch (appLocale.languageCode) {
    case 'ar':
      return '1';
    case 'ms':
      return '3';
    default:
      return '2';
  }
}

void printValue(String desc, e) {
  if (kDebugMode) {
    print("$desc: $e");
  }
}

TextStyle buttonTextStyle(BuildContext context) {
  if (Provider.of<ThemeProvider>(context, listen: false).isDarkMode) {
    return TextStyle(color: Colors.white);
  }

  return TextStyle(color: Colors.black);
}

Widget confirmButton(void Function()? onTap) {
  return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
      onPressed: onTap,
      child: Text('Confirm'));
}

Widget cancelButton(void Function()? onTap) {
  return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
      onPressed: onTap,
      child: Text('Cancel'));
}

Future<void> userFeedback() async {
  final InAppReview inAppReview = InAppReview.instance;
  if (await inAppReview.isAvailable()) {
    inAppReview.requestReview();
    GetStorage box = GetStorage();
    box.write('review', true);
  }
}

Future<void> checkLastLogin() async {
  GetStorage box = GetStorage();

  ///delete data for testing
  // box.remove('loginDate');

  ///get date first time login
  var formatDate = box.read('loginDate');

  ///get current date
  DateTime currentDate = DateTime.now();

  ///check if user already review
  bool hasReview = box.read('review') ?? false;

  if (formatDate != null) {
    DateTime? firstLogin = DateTime.parse(formatDate);

    ///condition to make review popup appear
    if (currentDate
        .difference(firstLogin)
        .inDays > 3 && !hasReview) {
      await userFeedback();
    }
  } else {
    ///condition if first login not set yet
    DateFormat dateFormat = DateFormat("yyyy-MM-dd");
    String string = dateFormat.format(currentDate);
    box.write('loginDate', string);
  }
}