import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:quran_tajweed3/auth/privacy_pop_up.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

// import '../../Routes/route.dart';
import '../../const.dart';
import '../components/color.button.dart';
import '../provider/theme_provider.dart';
import '../provider/user.provider.dart';

class SignupWidget extends StatefulWidget {
  const SignupWidget({Key? key}) : super(key: key);

  @override
  SignupWidgetState createState() => SignupWidgetState();
}

class SignupWidgetState extends State<SignupWidget>
    with SingleTickerProviderStateMixin {
  var _obsecure = true;
  var _obsecure2 = true;

  var loading = false;

  get theColor => Colors.transparent;
  final TextEditingController _email = TextEditingController();
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _pass1 = TextEditingController();
  final TextEditingController _pass2 = TextEditingController();

  bool _check = false;
  late AnimationController _animationController;

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 260),
    );

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Figma Flutter Generator SignupWidget - FRAME
    final appUser = Provider.of<AppUser>(context);
    final theme = Provider.of<ThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          context.go('/sign_in');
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
              : Row(
                  children: [
                    if (width > 540)
                      Container(
                        width: MediaQuery.of(context).size.width * 0.37,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: theme.isDarkMode
                                ? const Color.fromRGBO(255, 255, 255, 1)
                                : const Color(0xffFF9E0C),
                            width: 10,
                          ),
                          boxShadow: const [
                            BoxShadow(
                                color: Color.fromRGBO(0, 0, 0, 0.25),
                                offset: Offset(0, 4),
                                blurRadius: 4)
                          ],
                          color: theme.isDarkMode
                              ? const Color(0xff808BA1)
                              : const Color(0xffFFEEB0),
                        ),
                        child: Center(
                          child: SizedBox(
                            width: 400,
                            child: Text(
                              AppLocalizations.of(context)!
                                  .welcomeToQuranTajweedOfficialWebsite,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 50,
                                  letterSpacing:
                                      0 /*percentages not used in flutter. defaulting to zero*/,
                                  fontWeight: FontWeight.normal,
                                  height: 1),
                            ),
                          ),
                        ),
                      ),
                    Flexible(
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.isDarkMode
                              ? const Color.fromRGBO(78, 78, 78, 1)
                              : Colors.white,
                        ),
                        child: Center(
                          child: SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.asset(
                                        "assets/quranirab.png",
                                        width: 120,
                                        height: 120,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 40.0,
                                    ),
                                    child: Text(
                                        AppLocalizations.of(context)!
                                            .registerForQuranTajweed,
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        ///first name form
                                        Flexible(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              left: width > 600
                                                  ? width * .1
                                                  : 16.0,
                                            ),
                                            child: TextFormField(
                                              style: TextStyle(),
                                              cursorColor: theme.isDarkMode
                                                  ? Colors.white
                                                  : Colors.black,
                                              controller: _firstName,
                                              decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: theme.isDarkMode
                                                      ? const Color(0xff808BA1)
                                                      : const Color(0xffFFEEB0),
                                                  enabledBorder:
                                                      UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  border: UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .firstName,
                                                  labelStyle: TextStyle(
                                                    color: theme.isDarkMode
                                                        ? Colors.white70
                                                        : const Color.fromRGBO(
                                                            151, 151, 151, 1),
                                                    fontFamily: 'Poppins',
                                                    letterSpacing:
                                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  )),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 20),

                                        ///last name form
                                        Flexible(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              right: width > 600
                                                  ? width * .1
                                                  : 16.0,
                                            ),
                                            child: TextFormField(
                                              style: TextStyle(),
                                              cursorColor: theme.isDarkMode
                                                  ? Colors.white
                                                  : Colors.black,
                                              controller: _lastName,
                                              decoration: InputDecoration(
                                                  filled: true,
                                                  fillColor: theme.isDarkMode
                                                      ? const Color(0xff808BA1)
                                                      : const Color(0xffFFEEB0),
                                                  enabledBorder:
                                                      UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  focusedBorder:
                                                      UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  border: UnderlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    borderSide: BorderSide(
                                                        color: theColor),
                                                  ),
                                                  labelText:
                                                      AppLocalizations.of(
                                                              context)!
                                                          .lastName,
                                                  labelStyle: TextStyle(
                                                    color: theme.isDarkMode
                                                        ? Colors.white70
                                                        : const Color.fromRGBO(
                                                            151, 151, 151, 1),
                                                    fontFamily: 'Poppins',
                                                    letterSpacing:
                                                        0 /*percentages not used in flutter. defaulting to zero*/,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  )),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  ///email form
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.0,
                                      horizontal:
                                          width > 600 ? width * .1 : 16.0,
                                    ),
                                    child: TextFormField(
                                      style: TextStyle(),
                                      cursorColor: theme.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      controller: _email,
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: theme.isDarkMode
                                              ? const Color(0xff808BA1)
                                              : const Color(0xffFFEEB0),
                                          enabledBorder: UnderlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide:
                                                BorderSide(color: theColor),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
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
                                          )),
                                    ),
                                  ),

                                  ///password form
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal:
                                          width > 600 ? width * .1 : 16.0,
                                    ),
                                    child: TextFormField(
                                      style: TextStyle(),
                                      cursorColor: theme.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      obscureText: _obsecure,
                                      obscuringCharacter: '*',
                                      controller: _pass1,
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: theme.isDarkMode
                                              ? const Color(0xff808BA1)
                                              : const Color(0xffFFEEB0),
                                          suffixIcon: Padding(
                                            padding: const EdgeInsets.all(8.0),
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
                                          enabledBorder: UnderlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide:
                                                BorderSide(color: theColor),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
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
                                              height: 1)),
                                    ),
                                  ),

                                  ///reenter password form
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal:
                                          width > 600 ? width * .1 : 16.0,
                                    ),
                                    child: TextFormField(
                                      style: TextStyle(),
                                      cursorColor: theme.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                      obscureText: _obsecure2,
                                      obscuringCharacter: '*',
                                      controller: _pass2,
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: theme.isDarkMode
                                              ? const Color(0xff808BA1)
                                              : const Color(0xffFFEEB0),
                                          suffixIcon: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: IconButton(
                                              color: theme.isDarkMode
                                                  ? Colors.white
                                                  : Colors.black,
                                              onPressed: () {
                                                setState(() {});
                                                _obsecure2 = !_obsecure2;
                                              },
                                              icon: Icon(
                                                !_obsecure2
                                                    ? Icons.visibility
                                                    : Icons.visibility_off,
                                              ),
                                            ),
                                          ),
                                          enabledBorder: UnderlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            borderSide:
                                                BorderSide(color: theColor),
                                          ),
                                          focusedBorder: UnderlineInputBorder(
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
                                                  .confirmPass,
                                          labelStyle: TextStyle(
                                              color: theme.isDarkMode
                                                  ? Colors.white70
                                                  : const Color.fromRGBO(
                                                      151, 151, 151, 1),
                                              fontFamily: 'Poppins',
                                              letterSpacing:
                                                  0 /*percentages not used in flutter. defaulting to zero*/,
                                              fontWeight: FontWeight.normal,
                                              height: 1)),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Checkbox(
                                          activeColor: Colors.lightBlue,
                                          checkColor: Colors.white,
                                          tristate: false,
                                          value: _check,
                                          onChanged: (bool? value) {
                                            setState(() {
                                              _check = value!;
                                            });
                                          },
                                        ),
                                        SizedBox(width: 8),
                                        Flexible(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                                right: width > 600
                                                    ? width * .1
                                                    : 16.0),
                                            child: InkWell(
                                              onTap: () {
                                                if (kIsWeb) {
                                                  launchUrl(
                                                      Uri.parse(privacyPolicy));
                                                } else {
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              PopupWindow()));
                                                }
                                              },
                                              child: AutoSizeText(
                                                AppLocalizations.of(context)!
                                                    .iAgreeTermCondition,
                                                textAlign: TextAlign.left,
                                                maxLines: 4,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  letterSpacing:
                                                      0 /*percentages not used in flutter. defaulting to zero*/,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 16, horizontal: 8.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        AutoSizeText(
                                          AppLocalizations.of(context)!
                                              .haveAccSignIn,
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                              color: theme.isDarkMode
                                                  ? const Color.fromRGBO(
                                                      255, 255, 255, 1)
                                                  : const Color.fromRGBO(
                                                      0, 0, 0, 1),
                                              fontFamily: 'Poppins',
                                              letterSpacing:
                                                  0 /*percentages not used in flutter. defaulting to zero*/,
                                              fontWeight: FontWeight.normal,
                                              height: 1),
                                        ),
                                        InkWell(
                                          onTap: () => context.go('/sign_in'),
                                          child: AutoSizeText(
                                            AppLocalizations.of(context)!.here,
                                            textAlign: TextAlign.left,
                                            style: TextStyle(
                                                decoration:
                                                    TextDecoration.underline,
                                                color: theme.isDarkMode
                                                    ? const Color.fromRGBO(
                                                        255, 255, 255, 1)
                                                    : const Color.fromRGBO(
                                                        0, 0, 0, 1),
                                                fontFamily: 'Poppins',
                                                letterSpacing:
                                                    0 /*percentages not used in flutter. defaulting to zero*/,
                                                fontWeight: FontWeight.normal,
                                                height: 1),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ColorButton(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 16,
                                        horizontal: kIsWeb
                                            ? width * 0.1
                                            : width * .045),
                                    title: AppLocalizations.of(context)!.signUp,
                                    onTap: () async {
                                      bool emailValid = RegExp(
                                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                          .hasMatch(_email.text.trim());
                                      if (_pass1.text.isEmpty ||
                                          _pass2.text.isEmpty ||
                                          _firstName.text.isEmpty ||
                                          _lastName.text.isEmpty ||
                                          _email.text.isEmpty) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .fillAllField,
                                          ),
                                        );
                                      } else if (!emailValid) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .emailError,
                                          ),
                                        );
                                      } else if (_pass1.text.length < 6 ||
                                          _pass2.text.length < 6) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .passwordLengthError,
                                          ),
                                        );
                                      } else if (_pass1.text != _pass2.text) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .passwordError,
                                          ),
                                        );
                                      } else if (_check == false) {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .termConditionError,
                                          ),
                                        );
                                      } else {
                                        if (mounted) {
                                          setState(() {
                                            loading = true;
                                          });
                                        }

                                        try {
                                          var success = await appUser.signUp(
                                              email: _email.text,
                                              password: _pass1.text,
                                              lastName: _lastName.text,
                                              firstName: _firstName.text);
                                          await appUser
                                              .addUser(_firstName.text,
                                                  _lastName.text, _email.text)
                                              .then((value) {});
                                          if (!mounted) return;
                                          showTopSnackBar(
                                            Overlay.of(context),
                                            CustomSnackBar.success(
                                              message:
                                                  AppLocalizations.of(context)!
                                                      .newAccCreated,
                                            ),
                                          );
                                          if (success) {
                                            context.go('/landing/true');
                                          }

                                          if (mounted) {
                                            setState(() {
                                              loading = false;
                                            });
                                          }
                                        } catch (e) {
                                          if (mounted) {
                                            setState(() {});
                                          }
                                          loading = false;
                                          if (e.toString() ==
                                              '[firebase_auth/email-already-in-use] The email address is already in use by another account.') {
                                            showTopSnackBar(
                                                Overlay.of(context),
                                                CustomSnackBar.error(
                                                  message: AppLocalizations.of(
                                                          context)!
                                                      .duplicateEmail,
                                                ));
                                          } else {
                                            showTopSnackBar(
                                                Overlay.of(context),
                                                CustomSnackBar.error(
                                                    message: e.toString()));
                                          }
                                        }
                                      }
                                    },
                                    buttonColor: theme.isDarkMode
                                        ? const Color(0xff808AB1)
                                        : const Color(0xffFFB55F),
                                    textColor: theme.isDarkMode
                                        ? Colors.white
                                        : const Color.fromRGBO(0, 0, 0, 1),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
          size = 35;
        }
        break;
      case 'tablet':
        {
          size = 40;
        }
        break;
      case 'web':
        {
          size = 45;
        }
        break;
    }
    return size;
  }
}
