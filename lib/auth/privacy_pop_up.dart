import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../const.dart';
import '../provider/theme_provider.dart';

class PopupWindow extends StatefulWidget {
  const PopupWindow({super.key});

  @override
  PopupWindowState createState() => PopupWindowState();
}

class PopupWindowState extends State<PopupWindow> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(AppLocalizations.of(context)!.privacyPolicy,
            style: TextStyle(color: Colors.white)),
        backgroundColor:
            theme.isDarkMode ? Colors.blueGrey : Colors.orangeAccent,
      ),
      body: SafeArea(
        child: WebView(
          initialUrl: privacyPolicy,
          onWebViewCreated: (WebViewController webViewController) {},
        ),
      ),
    );
  }
}
