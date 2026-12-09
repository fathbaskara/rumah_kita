import 'package:flutter/material.dart';

import '../../domain/vehicle_calculator_service.dart';

class _HotspotCoord {
  final String key;
  final Offset anchor; // normalized (0..1) on vehicle body
  final Offset badge; // normalized (0..1) pin button location
  final IconData icon;

  const _HotspotCoord({
    required this.key,
    required this.anchor,
    required this.badge,
    required this.icon,
  });
}

class Vehicle2DIllustration extends StatelessWidget {
  final String vehicleType; // 'bike' | 'car'
  final Map<String, PointStatusSnapshot> pointStatuses;
  final String? selectedPointKey;
  final ValueChanged<String?> onSelectPoint;

  const Vehicle2DIllustration({
    super.key,
    required this.vehicleType,
    required this.pointStatuses,
    required this.selectedPointKey,
    required this.onSelectPoint,
  });

  static const List<_HotspotCoord> _bikeHotspots = [
    _HotspotCoord(
      key: 'front_tire',
      anchor: Offset(0.21, 0.70),
      badge: Offset(0.15, 0.20),
      icon: Icons.album_outlined,
    ),
    _HotspotCoord(
      key: 'brake_battery',
      anchor: Offset(0.39, 0.50),
      badge: Offset(0.41, 0.14),
      icon: Icons.bolt_rounded,
    ),
    _HotspotCoord(
      key: 'engine',
      anchor: Offset(0.50, 0.61),
      badge: Offset(0.63, 0.18),
      icon: Icons.settings_suggest_outlined,
    ),
    _HotspotCoord(
      key: 'oil',
      anchor: Offset(0.54, 0.73),
      badge: Offset(0.52, 0.88),
      icon: Icons.water_drop_outlined,
    ),
    _HotspotCoord(
      key: 'rear_tire',
      anchor: Offset(0.79, 0.70),
      badge: Offset(0.85, 0.22),
      icon: Icons.album_outlined,
    ),
  ];

  static const List<_HotspotCoord> _carHotspots = [
    _HotspotCoord(
      key: 'front_tire',
      anchor: Offset(0.24, 0.72),
      badge: Offset(0.15, 0.20),
      icon: Icons.album_outlined,
    ),
    _HotspotCoord(
      key: 'engine',
      anchor: Offset(0.27, 0.54),
      badge: Offset(0.38, 0.14),
      icon: Icons.settings_suggest_outlined,
    ),
    _HotspotCoord(
      key: 'brake_battery',
      anchor: Offset(0.43, 0.52),
      badge: Offset(0.62, 0.15),
      icon: Icons.bolt_rounded,
    ),
    _HotspotCoord(
      key: 'oil',
      anchor: Offset(0.35, 0.64),
      badge: Offset(0.47, 0.88),
      icon: Icons.water_drop_outlined,
    ),
    _HotspotCoord(
      key: 'rear_tire',
      anchor: Offset(0.77, 0.72),
      badge: Offset(0.85, 0.21),
      icon: Icons.album_outlined,
    ),
  ];

  static Color colorForHealth(ComponentHealthLevel level) {
    return switch (level) {
      ComponentHealthLevel.overdue => const Color(0xFFEF4444),
      ComponentHealthLevel.dueSoon => const Color(0xFFF59E0B),
      ComponentHealthLevel.healthy => const Color(0xFF10B981),
      ComponentHealthLevel.neutral => const Color(0xFF38BDF8),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isBike = vehicleType == 'bike';
    final hotspots = isBike ? _bikeHotspots : _carHotspots;

    return Container(
      height: 245,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          return Stack(
            children: [
              // 2D Blueprint Silhouette & Leader Lines
              Positioned.fill(
                child: CustomPaint(
                  painter: _VehicleBlueprintPainter(
                    isBike: isBike,
                    hotspots: hotspots,
                    pointStatuses: pointStatuses,
                    selectedKey: selectedPointKey,
                  ),
                ),
              ),

              // Top-left caption
              Positioned(
                left: 14,
                bottom: 10,
                child: Row(
                  children: [
                    _LegendDot(
                      color: const Color(0xFF10B981),
                      label: 'Aman',
                    ),
                    const SizedBox(width: 8),
                    _LegendDot(
                      color: const Color(0xFFF59E0B),
                      label: 'Segera',
                    ),
                    const SizedBox(width: 8),
                    _LegendDot(
                      color: const Color(0xFFEF4444),
                      label: 'Lewat',
                    ),
                  ],
                ),
              ),

              if (selectedPointKey != null)
                Positioned(
                  right: 10,
                  bottom: 6,
                  child: TextButton(
                    onPressed: () => onSelectPoint(null),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white70,
                      visualDensity: VisualDensity.compact,
                    ),
                    child: const Text(
                      'Reset Filter',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ),

              // Interactive Hotspot Pin Chips
              for (final spot in hotspots)
                Builder(
                  builder: (context) {
                    final snap = pointStatuses[spot.key];
                    final meta =
                        snap?.meta ??
                        VehicleCalculatorService.metaForKey(spot.key);
                    final color = colorForHealth(
                      snap?.health ?? ComponentHealthLevel.neutral,
                    );
                    final isSelected = selectedPointKey == spot.key;

                    const chipW = 94.0;
                    const chipH = 30.0;
                    final left = (spot.badge.dx * w - chipW / 2).clamp(
                      6.0,
                      w - chipW - 6.0,
                    );
                    final top = (spot.badge.dy * h - chipH / 2).clamp(
                      6.0,
                      h - chipH - 28.0,
                    );

                    return Positioned(
                      left: left,
                      top: top,
                      width: chipW,
                      height: chipH,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            onSelectPoint(isSelected ? null : spot.key);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(horizontal: 7),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? color
                                  : const Color(
                                      0xFF0F172A,
                                    ).withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: color,
                                width: isSelected ? 2 : 1.3,
                              ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color: color.withValues(alpha: 0.45),
                                        blurRadius: 10,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  spot.icon,
                                  size: 13,
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    meta.shortLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 10),
        ),
      ],
    );
  }
}

class _VehicleBlueprintPainter extends CustomPainter {
  final bool isBike;
  final List<_HotspotCoord> hotspots;
  final Map<String, PointStatusSnapshot> pointStatuses;
  final String? selectedKey;

  _VehicleBlueprintPainter({
    required this.isBike,
    required this.hotspots,
    required this.pointStatuses,
    required this.selectedKey,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Subtle Blueprint Grid
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 1;
    for (double x = 24; x < size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 24; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Ground line
    final groundY = size.height * 0.84;
    canvas.drawLine(
      Offset(size.width * 0.1, groundY),
      Offset(size.width * 0.9, groundY),
      Paint()
        ..color = const Color(0xFF38BDF8).withValues(alpha: 0.25)
        ..strokeWidth = 1.5,
    );

    if (isBike) {
      _draw2DBike(canvas, size);
    } else {
      _draw2DCar(canvas, size);
    }

    // 3. Draw Hotspot Anchor Dots & Leader Lines
    for (final spot in hotspots) {
      final snap = pointStatuses[spot.key];
      final color = Vehicle2DIllustration.colorForHealth(
        snap?.health ?? ComponentHealthLevel.neutral,
      );
      final isSelected = selectedKey == spot.key;

      final anchorPt = Offset(
        spot.anchor.dx * size.width,
        spot.anchor.dy * size.height,
      );
      final badgePt = Offset(
        spot.badge.dx * size.width,
        spot.badge.dy * size.height,
      );

      final linePaint = Paint()
        ..color = color.withValues(alpha: isSelected ? 0.95 : 0.6)
        ..strokeWidth = isSelected ? 2.0 : 1.2;
      canvas.drawLine(anchorPt, badgePt, linePaint);

      // Outer pulse halo on vehicle body
      canvas.drawCircle(
        anchorPt,
        isSelected ? 10 : 7,
        Paint()..color = color.withValues(alpha: isSelected ? 0.35 : 0.22),
      );
      // Solid dot on mechanical component
      canvas.drawCircle(anchorPt, isSelected ? 5 : 4, Paint()..color = color);
      canvas.drawCircle(
        anchorPt,
        isSelected ? 5 : 4,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }
  }

  void _draw2DBike(Canvas canvas, Size s) {
    final bodyFill = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.13)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = const Color(0xFF7DD3FC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final subStroke = Paint()
      ..color = const Color(0xFFBAE6FD).withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final fw = Offset(s.width * 0.21, s.height * 0.70);
    final rw = Offset(s.width * 0.79, s.height * 0.70);
    final wheelR = s.height * 0.135;

    // Front & Rear Tires + Rims + Brake Discs
    for (final center in [fw, rw]) {
      canvas.drawCircle(center, wheelR, stroke..strokeWidth = 3.2);
      canvas.drawCircle(center, wheelR * 0.68, subStroke);
      canvas.drawCircle(center, wheelR * 0.30, subStroke);
    }
    stroke.strokeWidth = 2.2;

    // Front fork & handlebar
    final stemTop = Offset(s.width * 0.33, s.height * 0.37);
    canvas.drawLine(fw, stemTop, stroke);
    canvas.drawLine(
      stemTop,
      Offset(s.width * 0.38, s.height * 0.35),
      stroke,
    );

    // Chassis / Tank / Seat / Tail Fairing silhouette
    final bodyPath = Path()
      ..moveTo(s.width * 0.27, s.height * 0.45) // front fairing nose
      ..quadraticBezierTo(
        s.width * 0.32,
        s.height * 0.38,
        s.width * 0.37,
        s.height * 0.43,
      )
      ..quadraticBezierTo(
        s.width * 0.45,
        s.height * 0.40,
        s.width * 0.51,
        s.height * 0.48,
      ) // fuel tank arch
      ..lineTo(s.width * 0.68, s.height * 0.47) // main seat
      ..lineTo(s.width * 0.83, s.height * 0.43) // tail section
      ..lineTo(s.width * 0.76, s.height * 0.54)
      ..lineTo(s.width * 0.58, s.height * 0.68)
      ..lineTo(s.width * 0.43, s.height * 0.68)
      ..close();

    canvas.drawPath(bodyPath, bodyFill);
    canvas.drawPath(bodyPath, stroke);

    // Engine block & crankcase (Mesin & Oli)
    final engineRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(s.width * 0.51, s.height * 0.63),
        width: s.width * 0.15,
        height: s.height * 0.15,
      ),
      const Radius.circular(6),
    );
    canvas.drawRRect(engineRect, bodyFill);
    canvas.drawRRect(engineRect, subStroke);

    // Swingarm & Exhaust muffler to rear wheel
    canvas.drawLine(Offset(s.width * 0.58, s.height * 0.66), rw, stroke);
    canvas.drawLine(
      Offset(s.width * 0.55, s.height * 0.71),
      Offset(s.width * 0.85, s.height * 0.63),
      stroke,
    );
  }

  void _draw2DCar(Canvas canvas, Size s) {
    final bodyFill = Paint()
      ..color = const Color(0xFF38BDF8).withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;
    final stroke = Paint()
      ..color = const Color(0xFF7DD3FC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeJoin = StrokeJoin.round;
    final subStroke = Paint()
      ..color = const Color(0xFFBAE6FD).withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    final fw = Offset(s.width * 0.24, s.height * 0.72);
    final rw = Offset(s.width * 0.77, s.height * 0.72);
    final wheelR = s.height * 0.115;

    // Car Side Silhouette
    final carPath = Path()
      ..moveTo(s.width * 0.10, s.height * 0.67)
      ..quadraticBezierTo(
        s.width * 0.10,
        s.height * 0.54,
        s.width * 0.18,
        s.height * 0.51,
      ) // front bumper & hood nose
      ..lineTo(s.width * 0.34, s.height * 0.47) // hood top
      ..lineTo(s.width * 0.46, s.height * 0.34) // windshield
      ..lineTo(s.width * 0.71, s.height * 0.34) // roof
      ..lineTo(s.width * 0.84, s.height * 0.47) // rear glass
      ..quadraticBezierTo(
        s.width * 0.90,
        s.height * 0.50,
        s.width * 0.90,
        s.height * 0.67,
      )
      ..lineTo(s.width * 0.84, s.height * 0.69)
      ..arcToPoint(
        Offset(s.width * 0.70, s.height * 0.69),
        radius: Radius.circular(wheelR * 1.25),
        clockwise: false,
      )
      ..lineTo(s.width * 0.31, s.height * 0.69)
      ..arcToPoint(
        Offset(s.width * 0.17, s.height * 0.69),
        radius: Radius.circular(wheelR * 1.25),
        clockwise: false,
      )
      ..close();

    canvas.drawPath(carPath, bodyFill);
    canvas.drawPath(carPath, stroke);

    // Cabin windows
    final winPath = Path()
      ..moveTo(s.width * 0.37, s.height * 0.47)
      ..lineTo(s.width * 0.47, s.height * 0.37)
      ..lineTo(s.width * 0.69, s.height * 0.37)
      ..lineTo(s.width * 0.79, s.height * 0.47)
      ..close();
    canvas.drawPath(winPath, subStroke);
    canvas.drawLine(
      Offset(s.width * 0.58, s.height * 0.37),
      Offset(s.width * 0.58, s.height * 0.67),
      subStroke,
    );

    // Under-hood schematic box (Engine & Oil bay)
    final engineBay = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        s.width * 0.21,
        s.height * 0.51,
        s.width * 0.18,
        s.height * 0.14,
      ),
      const Radius.circular(5),
    );
    canvas.drawRRect(engineBay, subStroke);

    // Front & Rear Wheels
    for (final center in [fw, rw]) {
      canvas.drawCircle(
        center,
        wheelR,
        Paint()..color = const Color(0xFF0F172A),
      );
      canvas.drawCircle(center, wheelR, stroke..strokeWidth = 3.0);
      canvas.drawCircle(center, wheelR * 0.58, subStroke);
      canvas.drawCircle(center, wheelR * 0.22, subStroke);
    }
  }

  @override
  bool shouldRepaint(covariant _VehicleBlueprintPainter oldDelegate) {
    return oldDelegate.isBike != isBike ||
        oldDelegate.selectedKey != selectedKey ||
        oldDelegate.pointStatuses != pointStatuses;
  }
}
