import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/theme_provider.dart';

Color getTextColor(context) {
  var theme = Provider.of<ThemeProvider>(context);
  if (theme.isDarkMode) {
    return Colors.white;
  } else {
    return Colors.black;
  }
}
