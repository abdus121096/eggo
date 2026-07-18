import 'dart:math' as math;

import 'package:flutter/material.dart';

class EggPainter extends CustomPainter {
  final double whiteProgress; 
  final double yolkProgress; 
  final double ringProgress; 
  final double steamPhase;
  final bool showSteam;

  EggPainter({
    required this.whiteProgress,
    required this.yolkProgress,
    required this.ringProgress,
    required this.steamPhase,
    required this.showSteam,
  });

  Path _eggPath(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(w / 2, 0)
      ..cubicTo(w * 0.2, 0, 0, h * 0.38, 0, h * 0.62)
      ..cubicTo(0, h * 0.88, w * 0.24, h, w / 2, h)
      ..cubicTo(w * 0.76, h, w, h * 0.88, w, h * 0.62)
      ..cubicTo(w, h * 0.38, w * 0.8, 0, w / 2, 0)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final eggAreaHeight = size.height - 40;
    final eggOffset = const Offset(0, 30);
    final eggSize = Size(size.width, eggAreaHeight);

    final ringCenter = Offset(size.width / 2, eggOffset.dy + eggAreaHeight / 2);
    final ringRadius = math.max(size.width, eggAreaHeight) / 2 + 14;
    final ringRect = Rect.fromCircle(center: ringCenter, radius: ringRadius);
    final bgRingPaint = Paint()
      ..color = const Color(0xFFF1DCB8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(ringRect, -math.pi / 2, math.pi * 2, false, bgRingPaint);
    final fgRingPaint = Paint()
      ..color = const Color(0xFFE8A33D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      ringRect,
      -math.pi / 2,
      math.pi * 2 * ringProgress,
      false,
      fgRingPaint,
    );

    if (showSteam) {
      final steamPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      for (final dx in [-24.0, 0.0, 24.0]) {
        final phase = (steamPhase + dx / 100) % 1.0;
        final baseY = eggOffset.dy - 6 - phase * 40;
        final wave = math.sin(phase * math.pi * 3) * 8;
        final path = Path()
          ..moveTo(size.width / 2 + dx, baseY)
          ..quadraticBezierTo(
            size.width / 2 + dx + wave,
            baseY - 10,
            size.width / 2 + dx,
            baseY - 20,
          );
        final opacity = (1 - phase).clamp(0.0, 1.0);
        steamPaint.color = Colors.white.withValues(alpha: 0.5 * opacity);
        canvas.drawPath(path, steamPaint);
      }
    }

    canvas.save();
    canvas.translate(eggOffset.dx, eggOffset.dy);
    final path = _eggPath(eggSize);

    canvas.drawShadow(path, Colors.brown.withValues(alpha: 0.3), 6, false);

    canvas.clipPath(path);

    final whiteColor = Color.lerp(
      const Color(0xFFE9E4D8).withValues(alpha: 0.55),
      const Color(0xFFFFFDF9),
      whiteProgress,
    )!;
    canvas.drawRect(Offset.zero & eggSize, Paint()..color = whiteColor);


    final shadingPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.5),
          Colors.transparent,
          Colors.brown.withValues(alpha: 0.08),
        ],
      ).createShader(Offset.zero & eggSize);
    canvas.drawRect(Offset.zero & eggSize, shadingPaint);

    final yolkCenter = Offset(eggSize.width / 2, eggSize.height * 0.62);
    final yolkRadiusRaw = eggSize.width * 0.34;
    final yolkRadiusCooked = eggSize.width * 0.27;
    final yolkRadius =
        yolkRadiusRaw + (yolkRadiusCooked - yolkRadiusRaw) * yolkProgress;

    final yolkColor = Color.lerp(
      const Color(0xFFFFC542),
      const Color(0xFFE0A233),
      yolkProgress,
    )!;

    if (yolkProgress < 0.5) {
      final spreadPaint = Paint()
        ..color = yolkColor.withValues(alpha: 0.35 * (1 - yolkProgress * 2).clamp(0.0, 1.0));
      canvas.drawOval(
        Rect.fromCenter(
          center: yolkCenter,
          width: yolkRadius * 2.6,
          height: yolkRadius * 1.9,
        ),
        spreadPaint,
      );
    }

    final yolkPaint = Paint()..color = yolkColor;
    canvas.drawOval(
      Rect.fromCenter(
        center: yolkCenter,
        width: yolkRadius * 2,
        height: yolkRadius * 1.7,
      ),
      yolkPaint,
    );

    final glossOpacity = (0.55 * (1 - yolkProgress)).clamp(0.0, 0.55);
    if (glossOpacity > 0.02) {
      final glossPaint = Paint()
        ..color = Colors.white.withValues(alpha: glossOpacity);
      canvas.drawOval(
        Rect.fromCenter(
          center: yolkCenter.translate(-yolkRadius * 0.35, -yolkRadius * 0.35),
          width: yolkRadius * 0.7,
          height: yolkRadius * 0.45,
        ),
        glossPaint,
      );
    }

    canvas.restore();

    canvas.save();
    canvas.translate(eggOffset.dx, eggOffset.dy);
    final outlinePaint = Paint()
      ..color = const Color(0xFFD8B27A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    canvas.drawPath(path, outlinePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant EggPainter oldDelegate) {
    return oldDelegate.whiteProgress != whiteProgress ||
        oldDelegate.yolkProgress != yolkProgress ||
        oldDelegate.ringProgress != ringProgress ||
        oldDelegate.steamPhase != steamPhase ||
        oldDelegate.showSteam != showSteam;
  }
}
