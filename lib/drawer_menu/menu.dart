import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../components/text_color.dart';
import '../const.dart';
import '../in_app_purchase/revenue_cat/components.dart';
import '../provider/theme_provider.dart';
import '../provider/user.provider.dart';
import '../share/share_utils.dart';

class Menu extends StatelessWidget {
  const Menu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<AppUser>(context).user;
    final themeProvider = Provider.of<ThemeProvider>(context);
    String appUrl =
        'https://play.google.com/store/apps/details?id=com.aqwise.quranirab';
    var image =
        'https://drive.google.com/uc?export=view&id=1S-L99u6eDlQbBjmLg59r3EHYrZerOxFK';

    return Drawer(
      semanticLabel: 'Menu',
      child: Material(
        color: Theme.of(context).primaryColor,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          children: <Widget>[
            const SizedBox(height: 10),
            Stack(
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.fromLTRB(30, 16, 0, 15),
                  child: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/logoQuranTajweed.png'),
                    radius: 20.0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(255, 0, 0, 0),
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.close),
                    color: getTextColor(context),
                    iconSize: 20,
                    splashRadius: 15,
                  ),
                ),
              ],
            ),
            Divider(
              color: Colors.grey[300],
              thickness: 1,
            ),
            const SizedBox(height: 18),
            buildMenuItem(
              text: AppLocalizations.of(context)!.home,
              icon: Icons.home_outlined,
              onTap: () {
                if (user != null) {
                  context.go('/home');
                }
              },
              darkMode: themeProvider.isDarkMode,
            ),
            const SizedBox(height: 16),
            buildMenuItem(
              text: AppLocalizations.of(context)!.aboutUs,
              icon: Icons.info_outline,
              onTap: () async {
                const url = 'https://aqwise.my';
                openBrowserURL(url: url, inApp: false);
              },
              darkMode: themeProvider.isDarkMode,
            ),
            if (user?.email != null) ...[
              const SizedBox(height: 16),
              buildMenuItem(
                text: AppLocalizations.of(context)!.userProfile,
                icon: Icons.person_outline,
                onTap: () {
                  context.go('/userProfile');
                },
                darkMode: themeProvider.isDarkMode,
              ),
            ],
            const SizedBox(height: 16),
            buildMenuItem(
              text: AppLocalizations.of(context)!.share,
              icon: Icons.share_outlined,
              onTap: () async {
                XFile fileForShare = await fileFromImageUrl(image, 'share');
                await Share.shareXFiles(
                  [fileForShare],
                  text: 'Great app. Check it now $appUrl',
                );
              },
              darkMode: themeProvider.isDarkMode,
            ),
            const SizedBox(height: 16),
            if (FirebaseAuth.instance.currentUser?.email != null) ...[
              buildMenuItem(
                text: AppLocalizations.of(context)!.logout,
                icon: Icons.exit_to_app,
                onTap: () async {
                  await AppUser.instance.signOut(context);
                },
                darkMode: themeProvider.isDarkMode,
              ),
            ] else ...[
              buildMenuItem(
                text: AppLocalizations.of(context)!.login,
                icon: Icons.login,
                onTap: () {
                  context.go('/sign_in'); // Replace with your route name for sign-in
                },
                darkMode: themeProvider.isDarkMode,
              ),
            ],
          ],
        ),
      ),
    );
  }
}


Widget buildMenuItem({
    required String text,
    required IconData icon,
    required bool darkMode,
    required var onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: (darkMode) ? Colors.white : Colors.black),
      title: Text(text,
          style: TextStyle(
            color: (darkMode) ? Colors.white : Colors.black,
          )),
      onTap: onTap,
    );
  }

  void selectedItem(BuildContext context, int index) {
    Navigator.of(context).pop();
  }

  Future openBrowserURL({
    required String url,
    bool inApp = false,
  }) async {
    await launchUrl(Uri.parse(url));
  }

  Future<bool> getPro() async {
    return appData.getPro();
  }

