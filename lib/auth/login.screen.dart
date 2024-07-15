//import 'package:flutter/foundation.dart';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';

import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import '../../components/typewriting.dart';
import '../components/color.button.dart';
import '../const.dart';
import '../provider/theme_provider.dart';
import '../provider/user.provider.dart';

class SigninWidget extends StatefulWidget {
  const SigninWidget({Key? key}) : super(key: key);

  @override
  State<SigninWidget> createState() => _SigninWidgetState();
}

class _SigninWidgetState extends State<SigninWidget> {
  var _obsecure = true;

  get theColor => Colors.transparent;
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  bool loading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appUser = Provider.of<AppUser>(context);
    final theme = Provider.of<ThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;

    // Soft green color
    Color accentColor = const Color.fromRGBO(156, 204, 101, 1);

    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
          body: loading
              ? Center(
            child: LoadingAnimationWidget.fourRotatingDots(
              size: 200,
              color: theme.isDarkMode
                  ? Colors.blueGrey
                  : Colors.orangeAccent,
            ),
          )
              : Container(
            width: MediaQuery.of(context).size.width,
            height: context.height(),
            decoration: BoxDecoration(
              color: theme.isDarkMode
                  ? const Color.fromRGBO(78, 78, 78, 1)
                  : const Color.fromRGBO(255, 255, 255, 1),
            ),
            child: SingleChildScrollView(
              child: SizedBox(
                height: context.height(),
                child: Stack(
                  children: <Widget>[
                    if (MediaQuery.of(context).size.width > 750)
                      Positioned(
                        top: 0,
                        left: -6,
                        child: Container(
                          width:
                          MediaQuery.of(context).size.width * 0.45,
                          height:
                          MediaQuery.of(context).size.height,
                          decoration: BoxDecoration(
                            color: theme.isDarkMode
                                ? const Color.fromRGBO(127, 139, 161, 1)
                                : const Color.fromRGBO(255, 243, 201, 1),
                            border: Border.all(
                              color: theme.isDarkMode
                                  ? const Color.fromRGBO(255, 255, 255, 1)
                                  : const Color.fromRGBO(255, 157, 11, 1),
                              width: 10,
                            ),
                          ),
                          child: Center(
                            child: TypewriterScreen(
                              text: AppLocalizations.of(context)!
                                  .helloWorld,
                            ),
                          ),
                        ),
                      ),

                    Align(
                      alignment: MediaQuery.of(context).size.width > 750
                          ? Alignment.centerRight
                          : Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: MediaQuery.of(context).size.width > 750
                              ? MediaQuery.of(context).size.width * 0.06
                              : 0,
                        ),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width > 750
                              ? MediaQuery.of(context).size.width * 0.5
                              : MediaQuery.of(context).size.width * 0.9,
                          height: MediaQuery.of(context).size.height,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Spacer(),
                                Container(
                                  width: 125,
                                  height: 112,
                                  decoration: const BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(25),
                                      topRight: Radius.circular(25),
                                      bottomLeft: Radius.circular(25),
                                      bottomRight: Radius.circular(25),
                                    ),
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'assets/quranirab.png',
                                      ),
                                      fit: BoxFit.fitWidth,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    AppLocalizations.of(context)!
                                        .loginToQuranTajweed,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.apply(
                                      color: theme.isDarkMode
                                          ? const Color.fromRGBO(
                                          255, 255, 255, 1)
                                          : const Color.fromRGBO(
                                          0, 0, 0, 1),
                                      fontFamily: 'Poppins',
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 32,
                                ),

                                /// Email Form
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: width < 600
                                        ? 10.0
                                        : width * .1,
                                  ),
                                  child: Center(
                                    child: TextFormField(
                                      style: TextStyle(
                                        color: theme.isDarkMode
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      cursorColor: theme.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      controller: _email,
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                            128, 139, 161, 1)
                                            : const Color.fromRGBO(
                                            255, 237, 176, 1),
                                        enabledBorder:
                                        UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        focusedBorder:
                                        UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        border: UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        labelText:
                                        AppLocalizations.of(context)!
                                            .email,
                                        labelStyle: TextStyle(
                                          color: theme.isDarkMode
                                              ? Colors.white70
                                              : const Color.fromRGBO(
                                              151, 151, 151, 1),
                                          fontFamily: 'Poppins',
                                          letterSpacing:
                                          0 /*percentages not used in flutter. defaulting to zero*/,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),

                                /// Password Form
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: width < 600
                                        ? 10.0
                                        : width * .1,
                                  ),
                                  child: Center(
                                    child: TextFormField(
                                      style: TextStyle(
                                        color: theme.isDarkMode
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      cursorColor: theme.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      obscureText: _obsecure,
                                      obscuringCharacter: '*',
                                      controller: _pass,
                                      decoration: InputDecoration(
                                        filled: true,
                                        fillColor: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                            128, 139, 161, 1)
                                            : const Color.fromRGBO(
                                            255, 237, 176, 1),
                                        suffixIcon: Padding(
                                          padding:
                                          const EdgeInsets.all(8.0),
                                          child: IconButton(
                                            color: theme.isDarkMode
                                                ? Colors.white
                                                : Colors.black,
                                            onPressed: () {
                                              setState(() {});
                                              _obsecure = !_obsecure;
                                            },
                                            icon: Icon(
                                              !_obsecure
                                                  ? Icons.visibility
                                                  : Icons.visibility_off,
                                            ),
                                          ),
                                        ),
                                        enabledBorder:
                                        UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        focusedBorder:
                                        UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        border: UnderlineInputBorder(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          borderSide:
                                          BorderSide(color: theColor),
                                        ),
                                        labelText:
                                        AppLocalizations.of(context)!
                                            .password,
                                        labelStyle: TextStyle(
                                          color: theme.isDarkMode
                                              ? Colors.white70
                                              : const Color.fromRGBO(
                                              151, 151, 151, 1),
                                          fontFamily: 'Poppins',
                                          letterSpacing:
                                          0 /*percentages not used in flutter. defaulting to zero*/,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () => context.go('/reset'),
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .forgotPassword,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                            255, 255, 255, 1)
                                            : const Color.fromRGBO(
                                            0, 0, 0, 1),
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        letterSpacing:
                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                        fontWeight: FontWeight.normal,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                ),

                                /// Login Button
                                ColorButton(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: kIsWeb
                                        ? width * 0.1
                                        : width * 0.03,
                                  ),
                                  title: AppLocalizations.of(context)!
                                      .login,
                                  onTap: () async {
                                    if (_pass.text == '' &&
                                        _email.text == '') {
                                      if (mounted) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message: AppLocalizations.of(
                                                context)!
                                                .fillAllField,
                                          ),
                                        );
                                      }
                                    } else {
                                      if (mounted) {
                                        setState(() {
                                          loading = true;
                                        });
                                      }
                                      try {
                                        await appUser
                                            .signIn(
                                          email: _email.text,
                                          password: _pass.text,
                                        )
                                            .then((value) {
                                          if (mounted) {
                                            setState(() {
                                              loading = false;
                                            });
                                          }
                                          if (appUser.user != null) {
                                            // Add a null check here
                                            context.go('/landing/false');
                                          }
                                        });
                                      } catch (e) {
                                        if (mounted) {
                                          setState(() {
                                            loading = false;
                                          });
                                          if (e.toString() ==
                                              "No user found for that email.") {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  AppLocalizations.of(
                                                      context)!
                                                      .noUserFound,
                                                ),
                                              ),
                                            );
                                          } else if (e.toString() ==
                                              "Wrong password provided for that user.") {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  AppLocalizations.of(
                                                      context)!
                                                      .wrongPassword,
                                                ),
                                              ),
                                            );
                                          } else if (e.toString() ==
                                              "Invalid Email.") {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  AppLocalizations.of(
                                                      context)!
                                                      .invalidEmail,
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                      }
                                    }
                                  },
                                  buttonColor: accentColor,
                                  textColor: theme.isDarkMode
                                      ? Colors.white
                                      : const Color.fromRGBO(0, 0, 0, 1),
                                ),

                                /// Register Button
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () => context.go('/sign_up'),
                                    child: Text(
                                      AppLocalizations.of(context)!
                                          .registerNewAccount,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: accentColor,
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        letterSpacing:
                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                        fontWeight: FontWeight.normal,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                ),

                                if (!kIsWeb && Platform.isIOS)
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      'Atau',
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                            255, 255, 255, 1)
                                            : const Color.fromRGBO(
                                            0, 0, 0, 1),
                                        fontFamily: 'Poppins',
                                        fontSize: 18,
                                        letterSpacing:
                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                        fontWeight: FontWeight.normal,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                if (!kIsWeb && Platform.isIOS)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 16,
                                      horizontal: width * 0.1,
                                    ),
                                    child: Center(
                                      child: SignInWithAppleButton(
                                        onPressed: () async {
                                          //apple login
                                          final credential =
                                          await SignInWithApple
                                              .getAppleIDCredential(
                                            scopes: [
                                              AppleIDAuthorizationScopes
                                                  .email,
                                              AppleIDAuthorizationScopes
                                                  .fullName,
                                            ],
                                          );
                                          final oAuthProvider =
                                          OAuthProvider('apple.com');
                                          final firebaseCredential =
                                          oAuthProvider.credential(
                                            idToken:
                                            credential.identityToken,
                                            accessToken:
                                            credential.authorizationCode,
                                          );
                                          //link with firebase
                                          var userCredential =
                                          await FirebaseAuth.instance
                                              .signInWithCredential(
                                              firebaseCredential);
                                          if (userCredential.user!
                                              .displayName ==
                                              null ||
                                              userCredential.user!
                                                  .displayName!
                                                  .isEmpty) {
                                            //update firebase name
                                            userCredential.user!
                                                .updateDisplayName(
                                              "${credential.givenName} ${credential.familyName}",
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),

                                if (!kIsWeb)
                                  InkWell(
                                    onTap: () async {
                                      await FirebaseAuth.instance
                                          .signInAnonymously();
                                    },
                                    child: Text(
                                      AppLocalizations.of(context)!.back,
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        decoration: TextDecoration.underline,
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                            255, 255, 255, 1)
                                            : const Color.fromRGBO(
                                            0, 0, 0, 1),
                                        fontFamily: 'Poppins',
                                        fontSize: 16,
                                        letterSpacing:
                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                        fontWeight: FontWeight.normal,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                Spacer(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }



  double getFont() {
    var platform = getPlatform(MediaQuery.of(context).size.width);
    var size = 0.0;
    switch (platform) {
      case 'mobile':
        {
          size = 30;
        }
        break;
      case 'tablet':
        {
          size = 35;
        }
        break;
      case 'web':
        {
          size = 40;
        }
        break;
    }
    return size;
  }
}
