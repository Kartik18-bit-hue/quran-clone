import 'package:auto_size_text/auto_size_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

//import '../../Routes/route.dart';
import '../../const.dart';
import '../provider/theme_provider.dart';

class ResetWidget extends StatefulWidget {
  const ResetWidget({Key? key}) : super(key: key);

  @override
  State<ResetWidget> createState() => _ResetWidgetState();
}

class _ResetWidgetState extends State<ResetWidget>
    with SingleTickerProviderStateMixin {
  final _emailTextController = TextEditingController();

  final _focusEmail = FocusNode();

  bool shouldButtonEnabled = true;

  bool countDownComplete = false; //Global boolean variable

  var isEnabled = false;

  get theColor => Colors.transparent;
  bool loading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    var size = MediaQuery.of(context).size;
    // Figma Flutter Generator SigninWidget - FRAME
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
                      child: Stack(children: <Widget>[
                        Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.only(
                                right: MediaQuery.of(context).size.width > 600
                                    ? MediaQuery.of(context).size.width * 0.06
                                    : 0),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width > 600
                                  ? MediaQuery.of(context).size.width * 0.5
                                  : MediaQuery.of(context).size.width * 0.9,
                              height: MediaQuery.of(context).size.height * 0.9,
                              child: Column(
                                children: [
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
                                                'assets/quranirab.png'),
                                            fit: BoxFit.fitWidth),
                                      )),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height >
                                            300
                                        ? MediaQuery.of(context).size.height *
                                            0.03
                                        : MediaQuery.of(context).size.height *
                                            0.9,
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!
                                        .forgotPassword,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                                255, 255, 255, 1)
                                            : const Color.fromRGBO(0, 0, 0, 1),
                                        fontFamily: 'Poppins',
                                        fontSize: getFont(),
                                        letterSpacing:
                                            0 /*percentages not used in flutter. defaulting to zero*/,
                                        fontWeight: FontWeight.normal,
                                        height: 1),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height >
                                            300
                                        ? MediaQuery.of(context).size.height *
                                            0.03
                                        : MediaQuery.of(context).size.height *
                                            0.9,
                                  ),
                                  Flexible(
                                    child: SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width >
                                                  600
                                              ? MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.35
                                              : MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.9,
                                      child: Text(
                                        AppLocalizations.of(context)!
                                            .enterEmail,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: theme.isDarkMode
                                                ? const Color.fromRGBO(
                                                    255, 255, 255, 1)
                                                : const Color.fromRGBO(
                                                    0, 0, 0, 1),
                                            fontFamily: 'Poppinslight',
                                            fontSize: 18,
                                            letterSpacing:
                                                0 /*percentages not used in flutter. defaulting to zero*/,
                                            fontWeight: FontWeight.normal,
                                            height: 1),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 40),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal:
                                            kIsWeb ? size.width * 0.12 : 10.0),
                                    child: Center(
                                      child: TextFormField(
                                        style: TextStyle(fontSize: 20),
                                        cursorColor: theme.isDarkMode
                                            ? Colors.white
                                            : Colors.black,
                                        controller: _emailTextController,
                                        focusNode: _focusEmail,
                                        decoration: InputDecoration(
                                            filled: true,
                                            fillColor: theme.isDarkMode
                                                ? const Color.fromRGBO(
                                                    128, 139, 161, 1)
                                                : const Color.fromRGBO(
                                                    255, 237, 176, 1),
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
                                  ),
                                  SizedBox(height: 60),
                                  MaterialButton(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    elevation: 0,
                                    minWidth: MediaQuery.of(context)
                                                .size
                                                .width >
                                            600
                                        ? MediaQuery.of(context).size.width *
                                            0.25
                                        : MediaQuery.of(context).size.width *
                                            0.9,
                                    height: 50,
                                    onPressed: () async {
                                      if (_emailTextController
                                          .text.isNotEmpty) {
                                        try {
                                          var email = _emailTextController.text;
                                          bool emailValid = RegExp(
                                                  r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                              .hasMatch(email);
                                          if (emailValid) {
                                            showTopSnackBar(
                                              Overlay.of(context),
                                              CustomSnackBar.success(
                                                message: AppLocalizations.of(
                                                        context)!
                                                    .sendEmail,
                                              ),
                                            );
                                            //send email
                                            await FirebaseAuth.instance
                                                .sendPasswordResetEmail(
                                                    email: _emailTextController
                                                        .text)
                                                .then((value) {
                                              context.go('/sign_in');
                                            });
                                          } else {
                                            showTopSnackBar(
                                              Overlay.of(context),
                                              CustomSnackBar.error(
                                                message: AppLocalizations.of(
                                                        context)!
                                                    .enterValidEmail,
                                              ),
                                            );
                                          }
                                        } on FirebaseAuthException catch (e) {
                                          showTopSnackBar(
                                              Overlay.of(context),
                                              CustomSnackBar.error(
                                                  message:
                                                      e.message!.replaceAll(
                                                "There is no user record corresponding to this identifier. The user may have been deleted",
                                                AppLocalizations.of(context)!
                                                    .noUser,
                                              )));
                                        }
                                      } else {
                                        showTopSnackBar(
                                          Overlay.of(context),
                                          CustomSnackBar.error(
                                            message:
                                                AppLocalizations.of(context)!
                                                    .insertEmail,
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width >
                                                  600
                                              ? MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.25
                                              : MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.9,
                                      height: 54,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20),
                                          bottomLeft: Radius.circular(20),
                                          bottomRight: Radius.circular(20),
                                        ),
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                                128, 138, 177, 1)
                                            : const Color.fromRGBO(
                                                255, 181, 94, 1),
                                      ),
                                      child: Center(
                                        child: AutoSizeText(
                                          AppLocalizations.of(context)!
                                              .resetPassword,
                                          textAlign: TextAlign.left,
                                          minFontSize: 20,
                                          style: TextStyle(
                                              color: theme.isDarkMode
                                                  ? Colors.white
                                                  : const Color.fromRGBO(
                                                      0, 0, 0, 1),
                                              fontFamily: 'Poppins',
                                              letterSpacing:
                                                  0 /*percentages not used in flutter. defaulting to zero*/,
                                              fontWeight: FontWeight.normal,
                                              height: 1),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  MaterialButton(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    elevation: 0,
                                    minWidth: MediaQuery.of(context)
                                                .size
                                                .width >
                                            600
                                        ? MediaQuery.of(context).size.width *
                                            0.25
                                        : MediaQuery.of(context).size.width *
                                            0.9,
                                    height: 50,
                                    onPressed: () => context.go('/sign_in'),
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width >
                                                  600
                                              ? MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.25
                                              : MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.9,
                                      height: 54,
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20),
                                          bottomLeft: Radius.circular(20),
                                          bottomRight: Radius.circular(20),
                                        ),
                                        color: theme.isDarkMode
                                            ? const Color.fromRGBO(
                                                128, 138, 177, 1)
                                            : const Color.fromRGBO(
                                                255, 181, 94, 1),
                                      ),
                                      child: Center(
                                        child: AutoSizeText(
                                          AppLocalizations.of(context)!.back,
                                          textAlign: TextAlign.left,
                                          minFontSize: 20,
                                          style: TextStyle(
                                              color: theme.isDarkMode
                                                  ? Colors.white
                                                  : const Color.fromRGBO(
                                                      0, 0, 0, 1),
                                              fontFamily: 'Poppins',
                                              letterSpacing:
                                                  0 /*percentages not used in flutter. defaulting to zero*/,
                                              fontWeight: FontWeight.normal,
                                              height: 1),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  )),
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
