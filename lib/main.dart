import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/onboarding/Onboarding.dart';
import 'package:quran_tajweed3/bookmark/bookmark_provider.dart';
import 'package:quran_tajweed3/provider/theme_provider.dart';
import 'package:quran_tajweed3/provider/user.provider.dart';
import 'package:quran_tajweed3/user.profile/user.profile.dart';

import 'auth/delete_account.dart';
import 'auth/forgetpassword.dart';
import 'auth/login.screen.dart';
import 'auth/signup.screen.dart';
import 'bookmark/bookmarked_verse_adapter.dart'; // Import the adapter
import 'bookmark/hive_manager.dart';
import 'const.dart';
import 'l10n/ms.language.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'navigation/navigation_screen.dart';



// Import Hive manager file

Future<void> main() async {
  Hive.initFlutter();
  WidgetsFlutterBinding.ensureInitialized();

  // Register the adapter
  Hive.registerAdapter(BookmarkedVerseAdapter());

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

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

  Locale _locale = mainLang;
  late DateTime _installationTime;

  var box = GetStorage(); //GetStorage

  late bool _oldUser;
  late GoRouter router;

  void initState() {
    _oldUser = box.read('old') ?? false;
    print(_oldUser);

    //in app review
    _installationTime = DateTime.parse(
        box.read('installationTime') ?? DateTime.now().toString());

    // Check if 3 days have passed since installation
    final daysPassed = DateTime.now().difference(_installationTime).inDays;
    if (daysPassed >= 3) {
      // Add the in-app review integration here
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final InAppReview inAppReview = InAppReview.instance;
        if (await inAppReview.isAvailable()) {
          inAppReview.requestReview();
        }
      });
    }
    router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (BuildContext context, GoRouterState state) {
            return (!_oldUser)
                ? kIsWeb
                ? NavigationScreen(index: 0,)
                : OnboardingScreen()
                : NavigationScreen(index: 0,);
          },
          routes: <RouteBase>[
            GoRoute(
              path: 'landing/:newUser',
              builder: (BuildContext context, GoRouterState state) {
                return OnboardingScreen();
              },
            ),
            GoRoute(
              path: 'sign_in',
              builder: (BuildContext context, GoRouterState state) {
                return const SigninWidget();
              },
            ),
            GoRoute(
              path: 'sign_up',
              builder: (BuildContext context, GoRouterState state) {
                return const SignupWidget();
              },
            ),
            GoRoute(
              path: 'reset',
              builder: (BuildContext context, GoRouterState state) {
                return const ResetWidget();
              },
            ),
            GoRoute(
              path: 'home',
              builder: (BuildContext context, GoRouterState state) {
                return NavigationScreen(index: 0,);
              },
            ),
            GoRoute(
              path: 'userProfile',
              builder: (BuildContext context, GoRouterState state) {
                return UserprofileWidget();
              },
            ),
            // GoRoute(
            //   path: 'privacyPolicy',
            //   builder: (BuildContext context, GoRouterState state) {
            //     return Privacypolicy();
            //   },
            // ),
            GoRoute(
              path: 'deleteAcc',
              builder: (BuildContext context, GoRouterState state) {
                return DeleteAccountScreen();
              },
            ),

          ],
        ),
      ],
    );
    super.initState();
  }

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
        ChangeNotifierProvider<AppUser>(create: (context) => AppUser()),
        ChangeNotifierProvider<BookmarkProvider>(create: (context) => BookmarkProvider()),
        // Add other providers as needed
      ],
      child: ChangeNotifierProvider(
        create: (context) => ThemeProvider(),
        builder: (context, _) {
          final themeProvider = Provider.of<ThemeProvider>(context);
          return MaterialApp.router(
            title: "QURAN TAJWEED",
            routerConfig: router,
            locale: _locale,
            themeMode: themeProvider.themeMode,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              MsMaterialLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('ms', 'MY'),
              Locale('en', 'US'),
            ],
            theme: themeProvider.isDarkMode
                ? QuranThemes.darkTheme
                : QuranThemes.lightTheme,
            darkTheme: QuranThemes.darkTheme,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}