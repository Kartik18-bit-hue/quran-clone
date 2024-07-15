import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class TypewriterScreen extends StatefulWidget {
  final String text;
  const TypewriterScreen({required this.text, super.key});

  @override
  _TypewriterScreenState createState() => _TypewriterScreenState();
}

class _TypewriterScreenState extends State<TypewriterScreen> {
  late String _fullText;
  String _displayedText = "";
  int _repeats = 0;
  final int _maxRepeats = 3;
  @override
  void initState() {
    super.initState();
    _fullText = widget.text;
    _startTyping();
  }

  void _startTyping() async {
    for (_repeats = 0; _repeats < _maxRepeats; _repeats++) {
      for (int i = 0; i < _fullText.length + 1; i++) {
        await Future.delayed(Duration(milliseconds: 100));
        setState(() {
          _displayedText = _fullText.substring(0, i);
        });
      }
      await Future.delayed(Duration(seconds: 1)); // Pause between repeats
      setState(() {
        _displayedText = ""; // Clear text for the next repeat
      });
    }
    setState(() {
      _displayedText = widget.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: AutoSizeText(
          _displayedText,
          style: TextStyle(
              fontFamily: 'Poppins',
              letterSpacing:
                  0 /*percentages not used in flutter. defaulting to zero*/,
              fontWeight: FontWeight.normal,
              height: 1),
          textAlign: TextAlign.center,
          minFontSize: 32,
        ),
      ),
    );
  }
}
