import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../services/vehicle_trip_recorder.dart';

/// 100% offline Strava-style 2D GPS trail renderer.
/// Color-codes segments by speed:
/// - Red (< 10 km/h): Macet / Idle
/// - Amber (10..30 km/h): Padat merayap
/// - Green (> 30 km/h): Lancar
class TripRouteCanvas extends StatelessWidget {
  final List<TrailPoint> points;
  final double height;

  const TripRouteCanvas({super.key, required this.points, this.height = 120});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(14),
      ),
      child: points.length < 2
          ? const Center(
              child: Text(
                'Rute GPS terlalu pendek untuk digambar',
                style: TextStyle(color: Colors.white54, fontSize: 11),
              ),
            )
          : CustomPaint(painter: _TripRoutePainter(points)),
    );
  }
}

class _TripRoutePainter extends CustomPainter {
  final List<TrailPoint> points;

  _TripRoutePainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle dark map grid
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (double x = 20; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 20; y < size.height; y += 20) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    var minLat = points.first.lat;
    var maxLat = points.first.lat;
    var minLng = points.first.lng;
    var maxLng = points.first.lng;

    for (final p in points) {
      minLat = math.min(minLat, p.lat);
      maxLat = math.max(maxLat, p.lat);
      minLng = math.min(minLng, p.lng);
      maxLng = math.max(maxLng, p.lng);
    }

    const pad = 16.0;
    final drawW = math.max(1.0, size.width - pad * 2);
    final drawH = math.max(1.0, size.height - pad * 2);
    final spanLng = math.max(0.0002, maxLng - minLng);
    final spanLat = math.max(0.0002, maxLat - minLat);
    final scale = math.min(drawW / spanLng, drawH / spanLat);

    final offsetX = pad + (drawW - spanLng * scale) / 2;
    final offsetY = pad + (drawH - spanLat * scale) / 2;

    Offset project(TrailPoint p) {
      final x = offsetX + (p.lng - minLng) * scale;
      final y = offsetY + (maxLat - p.lat) * scale;
      return Offset(x, y);
    }

    final segPaint = Paint()
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    for (var i = 1; i < points.length; i++) {
      final a = project(points[i - 1]);
      final b = project(points[i]);
      final spd = points[i].speedKmh;
      segPaint.color = spd < 10
          ? const Color(0xFFEF4444)
          : (spd < 30 ? const Color(0xFFF59E0B) : const Color(0xFF10B981));
      canvas.drawLine(a, b, segPaint);
    }

    // Start (green) & Finish (white/red) markers
    final startPt = project(points.first);
    final endPt = project(points.last);
    canvas.drawCircle(startPt, 5, Paint()..color = const Color(0xFF22C55E));
    canvas.drawCircle(endPt, 5, Paint()..color = Colors.white);
    canvas.drawCircle(endPt, 2.5, Paint()..color = const Color(0xFFEF4444));
  }

  @override
  bool shouldRepaint(covariant _TripRoutePainter oldDelegate) =>
      oldDelegate.points != points;
}
