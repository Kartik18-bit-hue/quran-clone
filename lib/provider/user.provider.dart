// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

//import '../../Routes/route.dart';
import '../../const.dart';
import '../in_app_purchase/revenue_cat/components.dart';

class AppUser extends ChangeNotifier {
  String? cid;
  String? pid;

  dynamic status;
  dynamic receipt;

  AppUser._() {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      notifyListeners();
    });
  }

  User? get user => FirebaseAuth.instance.currentUser;

  factory AppUser() => AppUser._();
  List role = [];

  static AppUser get instance => AppUser();
  FirebaseFirestore db = FirebaseFirestore.instance;


  Future<void> signOut(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    setDefault();
    context.pushReplacement("/landing/false");
  }

  Future<void> signIn({required String email, required String password}) async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) async {
        await getRole();
      });
      if (kDebugMode) {
        print('Sign in Successful');
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw ('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw ('Wrong password provided for that user.');
      } else if (e.code == 'invalid-email') {
        throw ('The email address is badly formatted.');
      } else {
        throw (e.toString());
      }
    }
  }

  Future<void> getRole() async {
    try {
      final docRef =
          db.collection("quranTajweedUsers").doc(AppUser.instance.user!.uid);
      await docRef.get().then(
        (value) {
          if (value['role'] == 'tester') {
            if (!role.contains('tester')) {
              role.add('tester');
            }
          } else {
            role = value['role'];
            if (role.contains(appRole)) {
              appData.changeRole(true);
            } else {
              appData.changeRole(false);
            }
          }
          notifyListeners();
          printValue("check role", role);
        },
      );
    } catch (e) {
      printValue("check error", e);
    }
  }

  Future<void> updateRole() async {
    if (!role.contains(appRole)) {
      role.add(appRole);
      db
          .collection("quranTajweedUsers")
          .doc(AppUser.instance.user!.uid)
          .set({"role": role}, SetOptions(merge: true));
    } else {
      printValue('check role', 'already exists');
    }
  }

  Future<void> updateName(String name) async {
    user!.updateDisplayName(name);
    notifyListeners();
  }

  Future<void> updatePassword(String password) async {
    user!.updatePassword(password);
    notifyListeners();
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      user!.updateDisplayName('$firstName $lastName');
      return true;
    } catch (e) {
      rethrow;
    }
  }

  final firestoreInstance = FirebaseFirestore.instance;

  Future<void> updatedata(
      String firstname, String lastname, String email) async {
    await firestoreInstance
        .collection("quranTajweedUsers")
        .doc(AppUser.instance.user!.uid)
        .set({
      "role": role,
      "first_name": firstname,
      "last_name": lastname,
      "email": email,
      "profileImage": AppUser.instance.user!.photoURL ?? "",
      "uid": AppUser.instance.user!.uid
    }, SetOptions(merge: true)).then((value) {
      printValue("check data", "Data added sucessfully");
    });
    var imageURL = AppUser.instance.user!.photoURL ?? "";
    var displayName = "$firstname $lastname";
    AppUser.instance.user!.updateDisplayName(displayName);
    AppUser.instance.user!.updatePhotoURL(imageURL);
  }

  Future<void> getData(
      String firstname, String lastname, String email, String url) async {
    await firestoreInstance
        .collection("quranIrabUsers")
        .get()
        .then((QuerySnapshot querySnapshot) {
      for (var doc in querySnapshot.docs) {
        firstname = doc["first_name"];
        lastname = doc["last_name"];
        email = doc["email"];
        url = doc["profileImage"];
      }
    });
  }

  Future<void> updateImage(String url) async {
    user!.updatePhotoURL(url);
    notifyListeners();
  }

  Future<void> updatePass(String newpass, String oldpass) async {
    AppUser.instance.signIn(email: user!.email!, password: oldpass);
    user!.updatePassword(newpass);
    notifyListeners();
  }

  void setCid(custId) {
    cid = custId;
    notifyListeners();
  }

  void setPid(id) {
    pid = id;
    notifyListeners();
  }

  void updateData(url, code) {
    receipt = url;
    status = code;
    notifyListeners();
  }

  Future<void> addUser(String firstName, lastName, email) {
    // Call the user's CollectionReference to add a new user
    CollectionReference users =
        FirebaseFirestore.instance.collection('quranTajweedUsers');
    return users
        .doc(AppUser.instance.user!.uid)
        .set({
          'role': [],
          'first_name': firstName, // John Doe
          'last_name': lastName, // Stokes and Sons
          'email': email,
          'uid': AppUser.instance.user!.uid
        })
        .then((value) => printValue("success", "User Added"))
        .catchError(
            (error) => printValue("check error", "Failed to add user: $error"));
  }

  void setDefault() {
    receipt = null;
    pid = null;
    status = null;
    role.clear();
    appData.changeRole(false);
    notifyListeners();
  }

  void upgradeRole() {
    role.add(appRole);
    notifyListeners();
  }

  Future<void> deleteAccount(
      {required String email,
      required String password,
      required BuildContext context}) async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      // await getRole();
      if (kDebugMode) {
        print('Sign in Successful');
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw ('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw ('Wrong password provided for that user.');
      } else if (e.code == 'invalid-email') {
        throw ('The email address is badly formatted.');
      } else {
        throw (e.toString());
      }
    }
  }
}
