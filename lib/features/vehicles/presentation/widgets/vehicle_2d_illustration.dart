import 'package:flutter/material.dart';

import '../../domain/vehicle_calculator_service.dart';

class _ComponentTileDef {
  final String key;
  final String label;
  final IconData icon;

  const _ComponentTileDef({
    required this.key,
    required this.label,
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

  static const List<_ComponentTileDef> _tiles = [
    _ComponentTileDef(
      key: 'front_tire',
      label: 'Ban Depan',
      icon: Icons.album_outlined,
    ),
    _ComponentTileDef(
      key: 'rear_tire',
      label: 'Ban Blkg',
      icon: Icons.tire_repair_outlined,
    ),
    _ComponentTileDef(
      key: 'engine',
      label: 'Mesin',
      icon: Icons.settings_suggest_outlined,
    ),
    _ComponentTileDef(
      key: 'oil',
      label: 'Oli',
      icon: Icons.water_drop_outlined,
    ),
    _ComponentTileDef(
      key: 'brake_battery',
      label: 'Rem & Aki',
      icon: Icons.bolt_rounded,
    ),
    _ComponentTileDef(
      key: 'other',
      label: 'Lainnya',
      icon: Icons.handyman_outlined,
    ),
  ];

  static Color colorForHealth(ComponentHealthLevel level) {
    return switch (level) {
      ComponentHealthLevel.overdue => const Color(0xFFEF4444),
      ComponentHealthLevel.dueSoon => const Color(0xFFF59E0B),
      ComponentHealthLevel.healthy => const Color(0xFF10B981),
      ComponentHealthLevel.neutral => const Color(0xFF64748B),
    };
  }

  static String _shortStatus(PointStatusSnapshot? snap) {
    if (snap == null || snap.latestLog == null) return 'Belum dicatat';
    if (snap.remainingKm != null) {
      final km = snap.remainingKm!;
      return km <= 0 ? 'Lewat ${km.abs()} km' : 'Sisa $km km';
    }
    if (snap.remainingEngineHours != null) {
      final h = snap.remainingEngineHours!;
      return h <= 0
          ? 'Lewat ${h.abs().toStringAsFixed(0)} jam'
          : 'Sisa ${h.toStringAsFixed(0)} jam';
    }
    if (snap.remainingDays != null) {
      final d = snap.remainingDays!;
      return d < 0 ? 'Lewat ${d.abs()} hr' : '$d hari lagi';
    }
    return 'Aman';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isBike = vehicleType == 'bike';

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  isBike ? Icons.two_wheeler_rounded : Icons.directions_car_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  isBike ? 'Motor' : 'Mobil',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
                const Spacer(),
                const _LegendDot(color: Color(0xFF10B981), label: 'Aman'),
                const SizedBox(width: 8),
                const _LegendDot(color: Color(0xFFF59E0B), label: 'Segera'),
                const SizedBox(width: 8),
                const _LegendDot(color: Color(0xFFEF4444), label: 'Lewat'),
                if (selectedPointKey != null) ...[
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: () => onSelectPoint(null),
                    child: Text(
                      'Reset',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _tiles.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, idx) {
                final tile = _tiles[idx];
                final snap = pointStatuses[tile.key];
                final color = colorForHealth(
                  snap?.health ?? ComponentHealthLevel.neutral,
                );
                final isSelected = selectedPointKey == tile.key;

                return Material(
                  color: isSelected
                      ? color.withValues(alpha: 0.16)
                      : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => onSelectPoint(isSelected ? null : tile.key),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? color
                              : theme.colorScheme.outlineVariant.withValues(
                                  alpha: 0.8,
                                ),
                          width: isSelected ? 1.8 : 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              CircleAvatar(
                                radius: 17,
                                backgroundColor: color.withValues(alpha: 0.14),
                                child: Icon(tile.icon, size: 19, color: color),
                              ),
                              Positioned(
                                right: -1,
                                top: -1,
                                child: Container(
                                  width: 9,
                                  height: 9,
                                  decoration: BoxDecoration(
                                    color: color,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: theme.colorScheme.surface,
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tile.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            _shortStatus(snap),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: snap?.latestLog == null
                                  ? Colors.grey
                                  : color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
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
        const SizedBox(width: 3),
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }
}
