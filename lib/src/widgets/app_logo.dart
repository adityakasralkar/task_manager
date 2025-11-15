import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _LogoPainter(),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Background gradient
    final bgGradient = ui.Gradient.linear(
      Offset(0, 0),
      Offset(size.width, size.height),
      [
        const Color(0xFF0b0f12),
        const Color(0xFF111417),
      ],
    );

    final bgPaint = Paint()
      ..shader = bgGradient
      ..style = PaintingStyle.fill;

    final bgRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(size.width * 0.2),
    );
    canvas.drawRRect(bgRect, bgPaint);

    // Glass fill gradient
    final glassFillGradient = ui.Gradient.linear(
      Offset(0, 0),
      Offset(size.width, size.height),
      [
        const Color(0xD9FFFFFF), // rgba(255,255,255,0.85)
        const Color(0x59FFFFFF), // rgba(255,255,255,0.35)
      ],
    );

    // Glass highlight gradient
    final glassHighlightGradient = ui.Gradient.linear(
      Offset(0, 0),
      Offset(0, size.height),
      [
        const Color(0x8CFFFFFF), // rgba(255,255,255,0.55)
        const Color(0x00FFFFFF), // rgba(255,255,255,0)
      ],
    );

    final glassPaint = Paint()
      ..shader = glassFillGradient
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = const Color(0x40FFFFFF) // rgba(255,255,255,0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    final highlightPaint = Paint()
      ..shader = glassHighlightGradient
      ..style = PaintingStyle.fill;

    // Scale factor
    final scale = size.width / 40;

    // Path 1
    final path1 = Path()
      ..moveTo(10.9986 * scale, 16.4086 * scale)
      ..lineTo(29.0268 * scale, 6 * scale)
      ..lineTo(28.5491 * scale, 13.408 * scale)
      ..lineTo(13.1954 * scale, 22.2724 * scale)
      ..close();

    canvas.drawPath(path1, glassPaint);
    canvas.drawPath(path1, strokePaint);

    // Path 2 with opacity
    final path2 = Path()
      ..moveTo(13.1955 * scale, 22.272 * scale)
      ..lineTo(25.8746 * scale, 14.9517 * scale)
      ..lineTo(25.3969 * scale, 22.3596 * scale)
      ..lineTo(15.3923 * scale, 28.1358 * scale)
      ..close();

    final glassPaint2 = Paint()
      ..shader = glassFillGradient
      ..style = PaintingStyle.fill
      ..color = const Color(0xB3FFFFFF); // opacity 0.7

    canvas.drawPath(path2, glassPaint2);

    // Path 3 with opacity
    final path3 = Path()
      ..moveTo(15.3909 * scale, 28.1362 * scale)
      ..lineTo(22.7211 * scale, 23.9041 * scale)
      ..lineTo(22.2434 * scale, 31.3121 * scale)
      ..lineTo(17.5878 * scale, 34 * scale)
      ..close();

    final glassPaint3 = Paint()
      ..shader = glassFillGradient
      ..style = PaintingStyle.fill
      ..color = const Color(0x80FFFFFF); // opacity 0.5

    canvas.drawPath(path3, glassPaint3);

    // Gloss overlay on path1
    final highlightPaint1 = Paint()
      ..shader = glassHighlightGradient
      ..style = PaintingStyle.fill
      ..color = const Color(0x99FFFFFF); // opacity 0.6

    canvas.drawPath(path1, highlightPaint1);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

