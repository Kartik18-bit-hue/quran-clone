import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
// import 'package:get_storage/get_storage.dart';
import 'package:lottie/lottie.dart';
import 'package:quran_tajweed3/const.dart';

import 'navigation_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // var box = GetStorage();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: OnBoardingSlider(
          headerBackgroundColor: primaryColor,
          finishButtonText: 'Get Started',
          finishButtonStyle: const FinishButtonStyle(
            backgroundColor: primaryColor,
          ),
          onFinish: () => {
            // box.write('newUser', false),
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => const NavigationScreen(index: 0)))
          },
          skipTextButton: Text(AppLocalizations.of(context)!.skip),
          background: [
            Lottie.asset("assets/json/animation_guyreadquran.json",
                width: size.width, height: size.height * 1.0),
            Lottie.asset("assets/json/animation_wrong.json",
                width: size.width, height: size.height * 0.6),
            Lottie.asset("assets/json/Animation-glassguyreadquran.json",
                width: size.width, height: size.height * 0.6),
          ],
          totalPage: 3,
          speed: 1.8,
          pageBodies: [
            ///1st page
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 48,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Qur'an Tajweed",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  Text(
                    "Learn Tajweed to launch the recitation of the Qur'an",
                  ),
                ],
              ),
            ),

            ///2nd page
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 500,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Significance",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  const Text(
                      "Avoid mistakes in reciting verses of the Qur'an and tajwid."),
                ],
              ),
            ),

            ///3rd page
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 500,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Benefit",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  const Text(
                      "Achieve confidence in the correct recitation of the Qur'an"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
