import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:lottie/lottie.dart';
import 'package:quran_tajweed3/const.dart';
import 'package:quran_tajweed3/navigation/navigation_screen.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool isNewUser = true; // Default value, assuming the user is new.

  @override
  void initState() {
    super.initState();
    checkIfUserIsNew();
  }

  void checkIfUserIsNew() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool newUserFlag = prefs.getBool('newUserFlag') ?? true;
    setState(() {
      isNewUser = newUserFlag;
    });
  }

  void markOnboardingComplete() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('newUserFlag', false);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    if (!isNewUser) {
      // User has already completed the onboarding, so navigate to another screen.
      return const NavigationScreen(
        index: 0,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: OnBoardingSlider(
          headerBackgroundColor: primaryColor,
          finishButtonText: AppLocalizations.of(context)!.get_started,
          finishButtonStyle: const FinishButtonStyle(
            backgroundColor: primaryColor,
          ),
          onFinish: () {
            markOnboardingComplete(); // Mark onboarding as completed for this user.
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => const NavigationScreen(
                          index: 0,
                        )));
          },
          skipTextButton: Text(
            AppLocalizations.of(context)!.skip,
            style: const TextStyle(color: Colors.amberAccent),
          ),
          background: [
            Lottie.asset(
              "assets/json/animation_guyreadquran.json",
              width: size.width,
              height: size.height * 1.0,
            ),
            Lottie.asset(
              "assets/json/Animation-glassguyreadquran.json",
              width: size.width,
              height: size.height * 0.6,
            ),
          ],
          totalPage: 2,
          speed: 1.8,
          pageBodies: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(height: 48),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Qur'an Tajweed",
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.first_message,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(height: 500),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      AppLocalizations.of(context)!.benefit,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      AppLocalizations.of(context)!.benefit_message,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
