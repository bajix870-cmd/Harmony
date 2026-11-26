import 'package:material_ui/material_ui.dart';

import '../theme/colors.dart';

class GuitarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Scale drawing according to available space
    final scale = size.shortestSide / 280;

    canvas.save();
    canvas.translate(
      (size.width - 280 * scale) / 2,
      (size.height - 280 * scale) / 2,
    );
    canvas.scale(scale);

    // Guitar body paint
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFD47FA6), Color(0xFF5B4B8A)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(const Rect.fromLTWH(70, 110, 150, 150));

    // Guitar body shape
    final bodyPath = Path()
      ..moveTo(140, 125)
      ..cubicTo(95, 100, 65, 135, 75, 180)
      ..cubicTo(80, 220, 105, 250, 140, 245)
      ..cubicTo(175, 250, 200, 220, 205, 180)
      ..cubicTo(215, 135, 185, 100, 140, 125)
      ..close();

    canvas.drawPath(bodyPath, bodyPaint);

    // Body outline
    final outlinePaint = Paint()
      ..color = HarmonyColors.accent.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    canvas.drawPath(bodyPath, outlinePaint);

    // Guitar neck
    final neckPaint = Paint()
      ..color = const Color(0xFFB58B75)
      ..style = PaintingStyle.fill;

    final neckPath = Path()
      ..moveTo(130, 125)
      ..lineTo(135, 35)
      ..lineTo(150, 35)
      ..lineTo(150, 125)
      ..close();

    canvas.drawPath(neckPath, neckPaint);

    // Neck outline
    canvas.drawPath(neckPath, outlinePaint);

    // Guitar head
    final headPaint = Paint()..color = const Color(0xFFB58B75);

    final headPath = Path()
      ..moveTo(135, 35)
      ..lineTo(130, 15)
      ..quadraticBezierTo(140, 5, 155, 15)
      ..lineTo(150, 35)
      ..close();

    canvas.drawPath(headPath, headPaint);
    canvas.drawPath(headPath, outlinePaint);

    // Sound hole
    final holePaint = Paint()
      ..color = const Color(0xFF0F1026)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(const Offset(140, 180), 23, holePaint);

    // Sound hole border
    final holeBorderPaint = Paint()
      ..color = HarmonyColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(const Offset(140, 180), 26, holeBorderPaint);

    // Guitar bridge
    final bridgePaint = Paint()
      ..color = const Color(0xFF30243D)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      const Offset(125, 215),
      const Offset(155, 215),
      bridgePaint,
    );

    // Guitar strings
    final stringsPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.75)
      ..strokeWidth = 0.8;

    for (int i = 0; i < 6; i++) {
      final x = 134.0 + (i * 2.4);

      canvas.drawLine(Offset(x, 18), Offset(x, 215), stringsPaint);
    }

    // Tuning pegs
    final pegPaint = Paint()
      ..color = HarmonyColors.accent
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 3; i++) {
      final y = 18.0 + (i * 6);

      canvas.drawCircle(Offset(126, y), 3, pegPaint);

      canvas.drawCircle(Offset(158, y), 3, pegPaint);
    }

    // Small decorative highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawArc(
      const Rect.fromLTWH(85, 145, 45, 75),
      2.0,
      2.0,
      false,
      highlightPaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GuitarPainter oldDelegate) {
    return false;
  }
}
