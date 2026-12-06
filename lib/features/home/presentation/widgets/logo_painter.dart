import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Custom vector fallback painter for the JelajahNusa logo.
class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final stroke = Paint()
      ..color = AppColors.orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.025
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(Offset(s / 2, s / 2), s * 0.46, stroke);

    final mountain = Path()
      ..moveTo(s * 0.2, s * 0.62)
      ..lineTo(s * 0.38, s * 0.34)
      ..lineTo(s * 0.48, s * 0.5)
      ..lineTo(s * 0.62, s * 0.26)
      ..lineTo(s * 0.8, s * 0.62);
    canvas.drawPath(mountain, stroke);

    for (int i = 0; i < 3; i++) {
      final y = s * (0.7 + 0.06 * i);
      final wave = Path()
        ..moveTo(s * 0.24, y)
        ..quadraticBezierTo(s * 0.37, y - s * 0.05, s * 0.5, y)
        ..quadraticBezierTo(s * 0.63, y + s * 0.05, s * 0.76, y);
      canvas.drawPath(wave, stroke);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
