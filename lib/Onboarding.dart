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
          finishButtonText: AppLocalizations.of(context)!.get_started,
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
          skipTextButton: Text(
            AppLocalizations.of(context)!.skip,
            style: const TextStyle(color: Colors.amberAccent),
          ),
          background: [
            Lottie.asset("assets/json/animation_guyreadquran.json",
                width: size.width, height: size.height * 1.0),
            // Lottie.asset("assets/json/animation_wrong.json",
            //     width: size.width, height: size.height * 0.6),
            Lottie.asset("assets/json/Animation-glassguyreadquran.json",
                width: size.width, height: size.height * 0.6),
          ],
          totalPage: 2,
          speed: 1.8,
          pageBodies: [
            ///1st page
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 48,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Qur'an Tajweed",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.first_message,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            ///2nd page
            // Container(
            //   padding: const EdgeInsets.symmetric(horizontal: 40),
            //   child: Column(
            //     children: <Widget>[
            //       const SizedBox(
            //         height: 500,
            //       ),
            //       Align(
            //         alignment: Alignment.center,
            //         child: Text(
            //           AppLocalizations.of(context)!.significance,
            //           style: Theme.of(context).textTheme.headlineLarge,
            //         ),
            //       ),
            //       Align(
            //           alignment: Alignment.center,
            //           child: Text(
            //             AppLocalizations.of(context)!.significance_message,
            //             textAlign: TextAlign.center,
            //           )),
            //     ],
            //   ),
            // ),
            //
            // ///3rd page
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: <Widget>[
                  const SizedBox(
                    height: 500,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      AppLocalizations.of(context)!.benefit,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  Align(
                      alignment: Alignment.center,
                      child: Text(
                        AppLocalizations.of(context)!.benefit_message,
                        textAlign: TextAlign.center,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
