import 'package:flutter/material.dart';

class TappableTextPainter extends CustomPainter {
  final String text;
  final TextStyle style;
  final Function(int) onCharacterTap;

  TappableTextPainter({
    required this.text,
    required this.style,
    required this.onCharacterTap,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final textSpan = TextSpan(text: text, style: style);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    );
    textPainter.layout(maxWidth: size.width);

    textPainter.paint(canvas, Offset.zero);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;

  @override
  bool hitTest(Offset position) {
    final textSpan = TextSpan(text: text, style: style);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    );
    textPainter.layout(maxWidth: double.infinity);

    final pos = textPainter.getPositionForOffset(position);
    final offset = pos.offset;
    if (offset >= 0 && offset < text.length) {
      onCharacterTap(offset);
      return true;
    }
    return false;
  }
}
class TappableText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Function(int) onCharacterTap;

  TappableText({
    required this.text,
    required this.style,
    required this.onCharacterTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final Offset localOffset = box.globalToLocal(details.globalPosition);
        final painter = TappableTextPainter(
          text: text,
          style: style,
          onCharacterTap: onCharacterTap,
        );
        painter.hitTest(localOffset);
      },
      child: CustomPaint(
        size: Size.infinite,
        painter: TappableTextPainter(
          text: text,
          style: style,
          onCharacterTap: onCharacterTap,
        ),
      ),
    );
  }
}

