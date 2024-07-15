import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../navigation/navigation_screen.dart';
import '../provider/user.provider.dart';
import 'login.screen.dart';


class LandingPage extends StatefulWidget {
  final bool isNew;

  const LandingPage({required this.isNew, Key? key}) : super(key: key);

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  bool loading = true;

  @override
  void initState() {
    // if (widget.isNew) {
    //   appData.changeRole(false);
    // }
    getJson();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<AppUser>(context).user;
    if (user != null) {
      return Scaffold(
        body: StreamBuilder<bool>(
            stream: FirebaseFirestore.instance
                .collection("_system_")
                .doc('maintenance')
                .snapshots()
                .map((event) => event.data()!['value']),
            builder: (context, snapshot) {
              if (snapshot.data == null) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (snapshot.data! && !kDebugMode) {
                return Center(
                  child: Text(
                    "Maintenance Mode",
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return NavigationScreen(index: 0,);
            }),
      );
    } else {
      return SigninWidget();
    }
  }

  Future<void> getJson() async {
    // if (!kIsWeb) {
    //   await Provider.of<AyaProvider>(context, listen: false).loadJson(context);
    // }
    if (mounted) {
      setState(() {
        loading = false;
      });
    }
  }
}
