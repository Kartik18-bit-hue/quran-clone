import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';

import '../../const.dart';
import '../provider/theme_provider.dart';
import '../provider/user.provider.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({Key? key}) : super(key: key);

  @override
  DeleteAccountScreenState createState() => DeleteAccountScreenState();
}

class DeleteAccountScreenState extends State<DeleteAccountScreen> {
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  // form key
  final _formKey = GlobalKey<FormState>();

  // editing controller
  final TextEditingController passwordController = TextEditingController();

  // firebase
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? user;

  //different variable for for different text form field
  bool _confirmPasswordVisible = false;

  /*void _incrementCounter() async {
    LoadingOverlay.of(context).show();
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      _counter++;
    });
    LoadingOverlay.of(context).hide();
  }*/

  // string for displaying the error Message
  String? errorMessage;

  //var _webViewController;

  //var loading = false;

  // void _logInWithFacebook() async {
  //   setState(() {loading = true;});
  //
  //   try{
  //     final facebookLoginResult = await FacebookAuth.instance.login();
  //     final userData = await FacebookAuth.instance.getUserData();
  //
  //     final facebookAuthCredential = FacebookAuthProvider.credential(facebookLoginResult.accessToken!.token);
  //     await FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
  //
  //     await FirebaseFirestore.instance.collection('Users').add({
  //       'email': userData['email'],
  //       'imageUrl': userData['picture']['data']['url'],
  //       'name': userData['name'],
  //       'uid' : userData['uid'],
  //     });
  //
  //     Navigator.pushAndRemoveUntil(
  //       context,
  //       MaterialPageRoute(
  //         builder: (BuildContext context) => HomePage(),
  //       ),
  //           (route) => false,
  //     );
  //   } on Exception catch (e) {
  //
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    var currentUser = FirebaseAuth.instance.currentUser!.email;
    return Consumer<AppUser>(builder: (context, user, _) {
      //email field

      MaterialApp(
        debugShowCheckedModeBanner: false,
      );

      //password field
      final passwordField = TextFormField(
          autofocus: false,
          obscureText: !_confirmPasswordVisible,
          controller: passwordController,
          validator: (value) {
            RegExp regex = RegExp(r'^.{6,}$');
            if (value!.isEmpty) {
              return (AppLocalizations.of(context)!.delAccRequiredPassword);
            }
            if (!regex.hasMatch(value)) {
              return (AppLocalizations.of(context)!.delAccEnterValidPassword);
            } else {
              return null;
            }
          },
          onSaved: (value) {
            passwordController.text = value!;
          },
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.vpn_key),
            contentPadding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
            hintText: AppLocalizations.of(context)!.delAccHintEnterPassword,
            suffixIcon: IconButton(
              icon: Icon(
                // Based on passwordVisible state choose the icon
                _confirmPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: Theme.of(context).primaryColorDark,
              ),
              onPressed: () {
                // Update the state i.e. toogle the state of passwordVisible variable
                setState(() {
                  _confirmPasswordVisible = !_confirmPasswordVisible;
                });
              },
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black),
            ),
          ));

      /* MaterialApp(
      debugShowCheckedModeBanner: false,
      _webViewController.loadUrl("about:blank"),
    );*/

      final loginButton = Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(30),
        color: Colors.redAccent,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 0,
          minWidth: double.maxFinite,
          height: 50,
          onPressed: () async {
            await signIn(currentUser!, passwordController.text);
            await FirebaseAnalytics.instance.logLogin();

            /*Future.delayed(const Duration(seconds: 2), () {
            setState(() {
              _isLoading = false;
            });
            // Here you can write your code
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LandingPage()),
            );
            //Navigator.pushReplacement(context, LandingPage())
          });*/
          },
          color: theme.isDarkMode
              ? const Color.fromRGBO(128, 138, 177, 1)
              : const Color.fromRGBO(255, 181, 94, 1),
          child: Text(AppLocalizations.of(context)!.deleteAccount,
              style: TextStyle(
                  color: theme.isDarkMode
                      ? Colors.white
                      : const Color.fromRGBO(0, 0, 0, 1),
                  fontFamily: 'PoppinsMedium',
                  fontSize: 16)),
        ),
      );

      final backButton = Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(30),
        color: Colors.redAccent,
        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 0,
          minWidth: double.maxFinite,
          height: 50,
          onPressed: () {
            context.go('/home');
          },
          color: theme.isDarkMode
              ? const Color.fromRGBO(128, 138, 177, 1)
              : const Color.fromRGBO(255, 181, 94, 1),
          child: Text(AppLocalizations.of(context)!.back,
              style: TextStyle(
                  color: theme.isDarkMode
                      ? Colors.white
                      : const Color.fromRGBO(0, 0, 0, 1),
                  fontFamily: 'PoppinsMedium',
                  fontSize: 16)),
        ),
      );

      return Scaffold(
          //FadeInImage.assetNetwork(placeholder: placeholderEmpty, image: "image.png");//true
          body: SafeArea(
              child: SingleChildScrollView(
                  child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(alignment: Alignment.center, children: <Widget>[
          Center(
            child: Container(
              color: theme.isDarkMode
                  ? const Color.fromRGBO(78, 78, 78, 1)
                  : Colors.white,
              height: MediaQuery.of(context).size.height,
              width: 600,
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.only(left: 0.0, right: 0.0),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      //space
                      Text(
                        AppLocalizations.of(context)!.deleteAccount,
                        style: TextStyle(
                          fontFamily: 'PoppinsSemiBold',
                          color: theme.isDarkMode
                              ? Colors.white
                              : const Color.fromRGBO(0, 0, 0, 1),
                          fontSize: 30,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.delAccDeletionPassword,
                        style: TextStyle(
                          fontFamily: 'PoppinsLight',
                          fontSize: 16.5,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.03),
                      Center(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                AppLocalizations.of(context)!.email,
                                style: TextStyle(
                                    color: Color(
                                      hexColor('f70505'),
                                    ),
                                    fontFamily: 'PoppinsRegular'),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            AutoSizeText(
                              ": $currentUser",
                              style: TextStyle(
                                  color: Color(
                                    hexColor('f70505'),
                                  ),
                                  fontFamily: 'PoppinsRegular'),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ), //space
                      Form(
                          key: _formKey,
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                const SizedBox(height: 10),
                                passwordField,
                                const SizedBox(height: 30),
                                loginButton,
                                const SizedBox(height: 10),
                                backButton,
                                const SizedBox(height: 10),
                              ]))
                    ],
                  ),
                ),
              ),
            ),
          )
        ]),
      ))));
    });
  }

  // login function
  Future<Type> signIn(String email, String password) async {
    if (_formKey.currentState!.validate()) {
      try {
        setState(() {});
        await _auth
            .signInWithEmailAndPassword(email: email, password: password)
            .then((uid) => {
                  setState(() {}),
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                        title: Text(AppLocalizations.of(context)!
                            .delAccConfirmationTitle),
                        content: Text(
                            AppLocalizations.of(context)!.delAccConfirmation),
                        actions: [
                          ElevatedButton(
                              onPressed: () async {
                                {
                                  ///delete user information
                                  await FirebaseFirestore.instance
                                      .collection('quranIrabUsers')
                                      .doc(AppUser.instance.user!
                                          .uid) // <-- Doc ID to be deleted.
                                      .delete() // <-- Delete
                                      .then((_) => printValue(
                                          "User information", 'Deleted'))
                                      .catchError((error) => printValue(
                                          "Delete failed", ' $error'));

                                  ///delete favourite
                                  await deleteFavorite(
                                      AppUser.instance.user!.uid);
                                  printValue("Favourite", 'Deleted');

                                  ///delete credential
                                  await AppUser.instance.user!.delete();
                                  printValue("User account", 'Deleted');

                                  if (!mounted) return;
                                  Navigator.pop(context);
                                  Fluttertoast.showToast(
                                      msg: AppLocalizations.of(context)!
                                          .accDeleted,
                                      toastLength: Toast.LENGTH_LONG);
                                  if (!mounted) return;
                                  context.go('/sign_in');
                                }
                              },
                              child: Text(
                                AppLocalizations.of(context)!.confirm,
                                style: TextStyle(color: black),
                              )),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child:
                                  Text(AppLocalizations.of(context)!.dismiss)),
                        ]),
                  ),
                });
      } on FirebaseAuthException catch (error) {
        setState(() {});
        switch (error.code) {
          case "invalid-email":
            errorMessage = AppLocalizations.of(context)!.delAccInvalidEmail;

            break;
          case "wrong-password":
            errorMessage = AppLocalizations.of(context)!.delAccWrongPassword;
            break;
          case "user-not-found":
            errorMessage = AppLocalizations.of(context)!.delAccUserNotFound;
            break;
          case "user-disabled":
            errorMessage = AppLocalizations.of(context)!.delAccUserDisabled;
            break;
          case "too-many-requests":
            errorMessage = AppLocalizations.of(context)!.delAccTooManyRequest;
            break;
          case "operation-not-allowed":
            errorMessage =
                AppLocalizations.of(context)!.delAccOperationNotAllowed;
            break;
          default:
            errorMessage = AppLocalizations.of(context)!.delAccErrorMessage;
        }
        Fluttertoast.showToast(msg: errorMessage!);
        printValue("print error", error.code);
      }
    }

    return User;
  }
}

int hexColor(String color) {
  //adding prefix
  String newColor = '0xff$color';
  //removing # sign
  newColor = newColor.replaceAll('#', '');
  //converting it to the integer
  int finalColor = int.parse(newColor);
  return finalColor;
}

Future<void> deleteFavorite(uid) async {
  final data = FirebaseFirestore.instance.collection('Users');
  try {
    Future<QuerySnapshot> favs = data
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('favorite-items')
        .get();
    await favs.then((value) {
      for (var element in value.docs) {
        data
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection("favorite-items")
            .doc(element.id)
            .delete()
            .then((value) => printValue("checking", "success"));
      }
    });
  } catch (e) {
    printValue("error", e.toString());
  }
}
