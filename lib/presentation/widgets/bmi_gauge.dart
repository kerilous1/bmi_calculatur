import 'dart:math';
import 'package:flutter/material.dart';

import '../../core/constants/app_dimens.dart';

/// Reusable animated BMI gauge — a 270° arc with progress, glow dot, and markers.
///
/// Painting steps:
/// 1. Track arc — 270° background rail (muted color).
/// 2. Progress arc — sweep gradient proportional to currentBmi/maxBmi.
/// 3. Glow dot — three concentric circles at the arc tip for depth.
/// 4. Scale markers — short lines at key BMI thresholds.
class BmiGauge extends StatelessWidget {
  final double currentBmi;
  final Color gaugeColor;
  final Color trackColor;

  const BmiGauge({
    super.key,
    required this.currentBmi,
    required this.gaugeColor,
    required this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppDimens.gaugeSize,
      height: AppDimens.gaugeSize,
      child: CustomPaint(
        painter: _GaugePainter(
          currentBmi: currentBmi,
          maxBmi: AppDimens.gaugeMaxBmi,
          gaugeColor: gaugeColor,
          trackColor: trackColor,
        ),
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double currentBmi;
  final double maxBmi;
  final Color gaugeColor;
  final Color trackColor;

  _GaugePainter({
    required this.currentBmi,
    required this.maxBmi,
    required this.gaugeColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - AppDimens.gaugePadding;

    // 270° arc from 135° start
    const startAngle = AppDimens.gaugeStartDeg * (pi / 180);
    const totalSweep = AppDimens.gaugeSweepDeg * (pi / 180);

    // 1. Track (background arc)
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppDimens.gaugeStrokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      totalSweep,
      false,
      trackPaint,
    );

    // 2. Progress arc
    final progress = (currentBmi / maxBmi).clamp(0.0, 1.0);
    final sweepAngle = totalSweep * progress;

    if (sweepAngle > 0.01) {
      final progressPaint = Paint()
        ..shader = SweepGradient(
          startAngle: startAngle,
          endAngle: startAngle + sweepAngle,
          colors: [gaugeColor.withAlpha(180), gaugeColor],
        ).createShader(Rect.fromCircle(center: center, radius: radius))
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppDimens.gaugeStrokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        progressPaint,
      );

      // 3. Glow dot at the arc tip
      final endAngle = startAngle + sweepAngle;
      final dotCenter = Offset(
        center.dx + radius * cos(endAngle),
        center.dy + radius * sin(endAngle),
      );

      canvas.drawCircle(
        dotCenter,
        AppDimens.gaugeDotOuter,
        Paint()
          ..color = gaugeColor.withAlpha(60)
          ..maskFilter =
              const MaskFilter.blur(BlurStyle.normal, AppDimens.gaugeBlurSigma),
      );
      canvas.drawCircle(
          dotCenter, AppDimens.gaugeDotMiddle, Paint()..color = gaugeColor);
      canvas.drawCircle(
          dotCenter, AppDimens.gaugeDotInner, Paint()..color = Colors.white);
    }

    // 4. Scale markers
    final markerPaint = Paint()
      ..color = trackColor
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (final bmi in AppDimens.gaugeMarkers) {
      final markerAngle =
          startAngle + totalSweep * (bmi / maxBmi).clamp(0.0, 1.0);
      final inner = Offset(
        center.dx + (radius - AppDimens.gaugeMarkerInset) * cos(markerAngle),
        center.dy + (radius - AppDimens.gaugeMarkerInset) * sin(markerAngle),
      );
      final outer = Offset(
        center.dx + (radius + AppDimens.gaugeMarkerInset) * cos(markerAngle),
        center.dy + (radius + AppDimens.gaugeMarkerInset) * sin(markerAngle),
      );
      canvas.drawLine(inner, outer, markerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.currentBmi != currentBmi || old.gaugeColor != gaugeColor;
}
