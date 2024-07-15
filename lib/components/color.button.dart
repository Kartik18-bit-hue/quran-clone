import 'package:animation_wrappers/animations/faded_scale_animation.dart';
import 'package:flutter/material.dart';

class ColorButton extends StatefulWidget {
  final String? title;
  final Color buttonColor;
  final Color textColor;
  final Function() onTap;
  final EdgeInsetsGeometry padding;
  const ColorButton({
    Key? key,
    required this.padding,
    required this.title,
    required this.onTap,
    required this.buttonColor,
    required this.textColor,
  }) : super(key: key);

  @override
  State<ColorButton> createState() => _ColorButtonState();
}

class _ColorButtonState extends State<ColorButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: GestureDetector(
          onTap: widget.onTap,
          child: FadedScaleAnimation(
            scaleDuration: const Duration(milliseconds: 600),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: widget.buttonColor),
              child: Center(
                  child: Text(
                widget.title!.toUpperCase(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: 15,
                    letterSpacing: 2,
                    color: widget.textColor,
                    fontWeight: FontWeight.bold),
              )),
            ),
          )),
    );
  }
}
