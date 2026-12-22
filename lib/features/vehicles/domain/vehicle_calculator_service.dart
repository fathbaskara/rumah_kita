import 'dart:math' as math;

import '../../../database/app_database.dart';

enum ComponentHealthLevel { neutral, healthy, dueSoon, overdue }

class VehiclePointMeta {
  final String key;
  final String shortLabel;
  final String fullLabel;
  final bool isFixed2DPoint;
  final int defaultIntervalKmBike;
  final int defaultIntervalKmCar;
  final int defaultIntervalDays;

  const VehiclePointMeta({
    required this.key,
    required this.shortLabel,
    required this.fullLabel,
    required this.isFixed2DPoint,
    required this.defaultIntervalKmBike,
    required this.defaultIntervalKmCar,
    required this.defaultIntervalDays,
  });
}

class PointStatusSnapshot {
  final VehiclePointMeta meta;
  final ComponentHealthLevel health;
  final VehicleLog? latestLog;
  final int? remainingKm;
  final int? remainingDays;
  final double? engineHoursSinceService;
  final double? remainingEngineHours;
  final String statusText;

  const PointStatusSnapshot({
    required this.meta,
    required this.health,
    required this.latestLog,
    required this.remainingKm,
    required this.remainingDays,
    this.engineHoursSinceService,
    this.remainingEngineHours,
    required this.statusText,
  });
}

class OilEngineHoursStats {
  final double hoursSinceLastOil;
  final double idleHoursSinceLastOil;
  final double effectiveWearHours;
  final double targetEngineHours;
  final double totalOilTopUpLitres;
  final String? latestOilLevelStatus;
  final int tripCountSinceLastOil;

  const OilEngineHoursStats({
    required this.hoursSinceLastOil,
    required this.idleHoursSinceLastOil,
    required this.effectiveWearHours,
    required this.targetEngineHours,
    required this.totalOilTopUpLitres,
    required this.latestOilLevelStatus,
    required this.tripCountSinceLastOil,
  });

  double get trafficIdlePercent => hoursSinceLastOil > 0
      ? (idleHoursSinceLastOil / hoursSinceLastOil) * 100.0
      : 0.0;

  double get progressRatio => targetEngineHours > 0
      ? (effectiveWearHours / targetEngineHours).clamp(0.0, 1.5)
      : 0.0;
}

class FuelEfficiencyStats {
  final double? latestKmPerLitre;
  final double? averageKmPerLitre;
  final double? averageCostPerKmIdr;
  final int totalFuelSpentIdr;
  final double totalLitres;
  final List<FuelTrendPoint> trendPoints;

  const FuelEfficiencyStats({
    required this.latestKmPerLitre,
    required this.averageKmPerLitre,
    required this.averageCostPerKmIdr,
    required this.totalFuelSpentIdr,
    required this.totalLitres,
    required this.trendPoints,
  });
}

class FuelTrendPoint {
  final DateTime date;
  final int odometerKm;
  final double kmPerLitre;

  const FuelTrendPoint({
    required this.date,
    required this.odometerKm,
    required this.kmPerLitre,
  });
}

class UpcomingVehicleSchedule {
  final String id;
  final String vehicleId;
  final String vehicleName;
  final String title;
  final String componentKey;
  final DateTime? dueDate;
  final int? dueOdometerKm;
  final int currentOdometerKm;
  final ComponentHealthLevel severity;
  final bool isTax;
  final int estimatedCostIdr;

  const UpcomingVehicleSchedule({
    required this.id,
    required this.vehicleId,
    required this.vehicleName,
    required this.title,
    required this.componentKey,
    required this.dueDate,
    required this.dueOdometerKm,
    required this.currentOdometerKm,
    required this.severity,
    required this.isTax,
    required this.estimatedCostIdr,
  });
}

class VehicleCalculatorService {
  static const List<VehiclePointMeta> fixed2DPoints = [
    VehiclePointMeta(
      key: 'front_tire',
      shortLabel: 'Ban Depan',
      fullLabel: 'Ban Depan & Velg',
      isFixed2DPoint: true,
      defaultIntervalKmBike: 15000,
      defaultIntervalKmCar: 40000,
      defaultIntervalDays: 365,
    ),
    VehiclePointMeta(
      key: 'rear_tire',
      shortLabel: 'Ban Blkg',
      fullLabel: 'Ban Belakang & Velg',
      isFixed2DPoint: true,
      defaultIntervalKmBike: 12000,
      defaultIntervalKmCar: 40000,
      defaultIntervalDays: 365,
    ),
    VehiclePointMeta(
      key: 'engine',
      shortLabel: 'Mesin',
      fullLabel: 'Mesin / Tune-Up / CVT',
      isFixed2DPoint: true,
      defaultIntervalKmBike: 4000,
      defaultIntervalKmCar: 10000,
      defaultIntervalDays: 180,
    ),
    VehiclePointMeta(
      key: 'oil',
      shortLabel: 'Oli',
      fullLabel: 'Oli Mesin / Transmisi',
      isFixed2DPoint: true,
      defaultIntervalKmBike: 2000,
      defaultIntervalKmCar: 5000,
      defaultIntervalDays: 90,
    ),
    VehiclePointMeta(
      key: 'brake_battery',
      shortLabel: 'Rem & Aki',
      fullLabel: 'Kampas Rem & Aki',
      isFixed2DPoint: true,
      defaultIntervalKmBike: 8000,
      defaultIntervalKmCar: 20000,
      defaultIntervalDays: 240,
    ),
  ];

  static const VehiclePointMeta otherPoint = VehiclePointMeta(
    key: 'other',
    shortLabel: 'Lainnya',
    fullLabel: 'Lainnya (Di Luar Titik Tetap)',
    isFixed2DPoint: false,
    defaultIntervalKmBike: 5000,
    defaultIntervalKmCar: 10000,
    defaultIntervalDays: 180,
  );

  static VehiclePointMeta metaForKey(String key) {
    for (final p in fixed2DPoints) {
      if (p.key == key) return p;
    }
    if (key == 'other') return otherPoint;
    if (key == 'fuel') {
      return const VehiclePointMeta(
        key: 'fuel',
        shortLabel: 'BBM',
        fullLabel: 'Isi BBM (Bensin/Solar)',
        isFixed2DPoint: false,
        defaultIntervalKmBike: 0,
        defaultIntervalKmCar: 0,
        defaultIntervalDays: 0,
      );
    }
    if (key == 'annual_tax') {
      return const VehiclePointMeta(
        key: 'annual_tax',
        shortLabel: 'Pajak STNK',
        fullLabel: 'Pajak Tahunan (STNK)',
        isFixed2DPoint: false,
        defaultIntervalKmBike: 0,
        defaultIntervalKmCar: 0,
        defaultIntervalDays: 365,
      );
    }
    return const VehiclePointMeta(
      key: 'five_year_tax',
      shortLabel: 'Pajak 5 Thn',
      fullLabel: 'Pajak 5 Tahunan (Ganti Plat)',
      isFixed2DPoint: false,
      defaultIntervalKmBike: 0,
      defaultIntervalKmCar: 0,
      defaultIntervalDays: 1825,
    );
  }

  /// Computes chronological per-fillup `km/L` map (`logId -> kmPerLitre`)
  /// sorted by transaction date (`serviceDate`), using `vehicle.initialOdometerKm`
  /// as the baseline for the first fill-up, and determines `latestOdometerKm`
  /// from the newest transaction/trip by date.
  static ({Map<String, double?> kmPerLitreByLogId, int latestOdometerKm})
  recalculateFuelAndOdometer({
    required Vehicle vehicle,
    required List<VehicleLog> activeLogs,
    List<VehicleTrip> activeTrips = const [],
  }) {
    var latestOdo = vehicle.initialOdometerKm;
    var latestDateMs = -1;
    var latestCreatedMs = -1;

    for (final log in activeLogs) {
      if (log.odometerKm <= 0) continue;
      if (log.serviceDate > latestDateMs ||
          (log.serviceDate == latestDateMs &&
              log.createdAt > latestCreatedMs)) {
        latestDateMs = log.serviceDate;
        latestCreatedMs = log.createdAt;
        latestOdo = log.odometerKm;
      }
    }

    for (final trip in activeTrips) {
      if (trip.odometerEndKm <= 0) continue;
      if (trip.endTime > latestDateMs ||
          (trip.endTime == latestDateMs && trip.createdAt > latestCreatedMs)) {
        latestDateMs = trip.endTime;
        latestCreatedMs = trip.createdAt;
        latestOdo = trip.odometerEndKm;
      }
    }

    final fuelLogs = activeLogs.where((l) => l.logType == 'fuel').toList()
      ..sort((a, b) {
        final byDate = a.serviceDate.compareTo(b.serviceDate);
        if (byDate != 0) return byDate;
        final byCreated = a.createdAt.compareTo(b.createdAt);
        if (byCreated != 0) return byCreated;
        return a.odometerKm.compareTo(b.odometerKm);
      });

    final result = <String, double?>{};
    int? prevOdo = vehicle.initialOdometerKm > 0
        ? vehicle.initialOdometerKm
        : null;
    var pendingLitres = 0.0;

    for (final current in fuelLogs) {
      final litres = current.fuelLitres ?? 0;
      if (current.odometerKm <= 0) {
        result[current.id] = null;
        if (litres > 0) pendingLitres += litres;
        continue;
      }

      final totalBurnedLitres = litres + pendingLitres;
      if (prevOdo != null &&
          totalBurnedLitres > 0 &&
          current.odometerKm > prevOdo) {
        final distance = current.odometerKm - prevOdo;
        result[current.id] = distance / totalBurnedLitres;
      } else {
        result[current.id] = null;
      }
      prevOdo = current.odometerKm;
      pendingLitres = 0.0;
    }

    return (kmPerLitreByLogId: result, latestOdometerKm: latestOdo);
  }

  static FuelEfficiencyStats computeFuelStats(
    List<VehicleLog> activeLogs, {
    int initialOdometerKm = 0,
  }) {
    final fuelLogs = activeLogs.where((l) => l.logType == 'fuel').toList()
      ..sort((a, b) {
        final byDate = a.serviceDate.compareTo(b.serviceDate);
        if (byDate != 0) return byDate;
        final byCreated = a.createdAt.compareTo(b.createdAt);
        if (byCreated != 0) return byCreated;
        return a.odometerKm.compareTo(b.odometerKm);
      });

    if (fuelLogs.isEmpty) {
      return const FuelEfficiencyStats(
        latestKmPerLitre: null,
        averageKmPerLitre: null,
        averageCostPerKmIdr: null,
        totalFuelSpentIdr: 0,
        totalLitres: 0,
        trendPoints: [],
      );
    }

    var totalFuelSpent = 0;
    var totalLitres = 0.0;
    var measuredDistanceKm = 0;
    var measuredLitres = 0.0;
    var measuredCostIdr = 0;
    double? latestKml;
    final trend = <FuelTrendPoint>[];

    int? prevOdo = initialOdometerKm > 0 ? initialOdometerKm : null;
    var pendingLitres = 0.0;
    var pendingCost = 0;

    for (final log in fuelLogs) {
      final litres = log.fuelLitres ?? 0;
      totalFuelSpent += log.totalCostIdr;
      totalLitres += litres;

      if (log.odometerKm <= 0) {
        if (litres > 0) pendingLitres += litres;
        pendingCost += log.totalCostIdr;
        continue;
      }

      final burnedLitres = litres + pendingLitres;
      final burnedCost = log.totalCostIdr + pendingCost;

      if (prevOdo != null && burnedLitres > 0 && log.odometerKm > prevOdo) {
        final dist = log.odometerKm - prevOdo;
        final kml = dist / burnedLitres;
        latestKml = kml;
        measuredDistanceKm += dist;
        measuredLitres += burnedLitres;
        measuredCostIdr += burnedCost;
        trend.add(
          FuelTrendPoint(
            date: DateTime.fromMillisecondsSinceEpoch(log.serviceDate),
            odometerKm: log.odometerKm,
            kmPerLitre: kml,
          ),
        );
      }
      prevOdo = log.odometerKm;
      pendingLitres = 0.0;
      pendingCost = 0;
    }

    final avgKml = (measuredDistanceKm > 0 && measuredLitres > 0)
        ? (measuredDistanceKm / measuredLitres)
        : null;
    final avgCostPerKm = measuredDistanceKm > 0
        ? (measuredCostIdr / measuredDistanceKm)
        : null;

    return FuelEfficiencyStats(
      latestKmPerLitre: latestKml,
      averageKmPerLitre: avgKml,
      averageCostPerKmIdr: avgCostPerKm,
      totalFuelSpentIdr: totalFuelSpent,
      totalLitres: totalLitres,
      trendPoints: trend,
    );
  }

  static OilEngineHoursStats computeOilEngineHours({
    required Vehicle vehicle,
    required List<VehicleLog> activeLogs,
    required List<VehicleTrip> activeTrips,
  }) {
    final oilLogs =
        activeLogs
            .where((l) => l.componentPoint == 'oil' && l.logType == 'maintenance')
            .toList()
          ..sort((a, b) => b.serviceDate.compareTo(a.serviceDate));

    final latestOil = oilLogs.isNotEmpty ? oilLogs.first : null;
    final sinceMs = latestOil?.serviceDate ?? 0;
    final defaultTarget = vehicle.vehicleType == 'bike' ? 50.0 : 100.0;
    final targetHours = latestOil?.nextDueEngineHours ?? defaultTarget;

    var totalSec = 0;
    var idleSec = 0;
    var wearHours = 0.0;
    var tripCount = 0;

    for (final trip in activeTrips) {
      if (trip.startTime >= sinceMs) {
        tripCount += 1;
        totalSec += trip.durationSeconds;
        idleSec += trip.idleSeconds;
        wearHours += (trip.durationSeconds / 3600.0) * trip.engineWearFactor;
      }
    }

    var totalTopUp = 0.0;
    String? latestLevel;
    for (final log in oilLogs) {
      if (log.serviceDate >= sinceMs) {
        totalTopUp += log.oilTopUpLitres ?? 0;
        latestLevel ??= log.oilLevelStatus;
      }
    }

    return OilEngineHoursStats(
      hoursSinceLastOil: totalSec / 3600.0,
      idleHoursSinceLastOil: idleSec / 3600.0,
      effectiveWearHours: wearHours,
      targetEngineHours: targetHours,
      totalOilTopUpLitres: totalTopUp,
      latestOilLevelStatus: latestLevel,
      tripCountSinceLastOil: tripCount,
    );
  }

  static Map<String, PointStatusSnapshot> evaluate2DPointStatuses({
    required Vehicle vehicle,
    required List<VehicleLog> activeLogs,
    List<VehicleTrip> activeTrips = const [],
    DateTime? referenceNow,
  }) {
    final now = referenceNow ?? DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final warnKmThreshold = vehicle.vehicleType == 'bike' ? 300 : 500;
    final warnHoursThreshold = vehicle.vehicleType == 'bike' ? 8.0 : 15.0;
    final map = <String, PointStatusSnapshot>{};

    for (final meta in [...fixed2DPoints, otherPoint]) {
      final logsForPoint =
          activeLogs.where((l) => l.componentPoint == meta.key).toList()..sort(
            (a, b) => b.serviceDate != a.serviceDate
                ? b.serviceDate.compareTo(a.serviceDate)
                : b.odometerKm.compareTo(a.odometerKm),
          );

      if (logsForPoint.isEmpty) {
        map[meta.key] = PointStatusSnapshot(
          meta: meta,
          health: ComponentHealthLevel.neutral,
          latestLog: null,
          remainingKm: null,
          remainingDays: null,
          statusText: 'Belum ada riwayat servis',
        );
        continue;
      }

      final latest = logsForPoint.first;
      int? remKm;
      int? remDays;
      double? hoursSince;
      double? remHours;
      var health = ComponentHealthLevel.healthy;

      if (!latest.isScheduleResolved) {
        if (latest.nextDueOdometerKm != null) {
          remKm = latest.nextDueOdometerKm! - vehicle.currentOdometerKm;
        }
        if (latest.nextDueDate != null) {
          final dueDt = DateTime.fromMillisecondsSinceEpoch(
            latest.nextDueDate!,
          );
          final dueDay = DateTime(dueDt.year, dueDt.month, dueDt.day);
          remDays = dueDay.difference(todayStart).inDays;
        }
        if (latest.nextDueEngineHours != null &&
            latest.nextDueEngineHours! > 0) {
          var wearH = 0.0;
          for (final t in activeTrips) {
            if (t.startTime >= latest.serviceDate) {
              wearH += (t.durationSeconds / 3600.0) * t.engineWearFactor;
            }
          }
          hoursSince = wearH;
          remHours = latest.nextDueEngineHours! - wearH;
        }

        final isOverdue =
            (remKm != null && remKm <= 0) ||
            (remDays != null && remDays < 0) ||
            (remHours != null && remHours <= 0);
        final isDueSoon =
            (remKm != null && remKm <= warnKmThreshold) ||
            (remDays != null && remDays <= 14) ||
            (remHours != null && remHours <= warnHoursThreshold);

        if (isOverdue) {
          health = ComponentHealthLevel.overdue;
        } else if (isDueSoon) {
          health = ComponentHealthLevel.dueSoon;
        }
      }

      final parts = <String>[];
      if (remKm != null) {
        parts.add(
          remKm <= 0 ? 'Lewat ${remKm.abs()} km' : 'Sisa $remKm km lagi',
        );
      }
      if (remHours != null) {
        parts.add(
          remHours <= 0
              ? 'Lewat ${remHours.abs().toStringAsFixed(1)} jam jalan'
              : 'Sisa ${remHours.toStringAsFixed(1)} jam jalan',
        );
      }
      if (remDays != null) {
        parts.add(
          remDays < 0
              ? 'Terlambat ${remDays.abs()} hari'
              : (remDays == 0 ? 'Jatuh tempo hari ini' : '$remDays hari lagi'),
        );
      }

      map[meta.key] = PointStatusSnapshot(
        meta: meta,
        health: health,
        latestLog: latest,
        remainingKm: remKm,
        remainingDays: remDays,
        engineHoursSinceService: hoursSince,
        remainingEngineHours: remHours,
        statusText: parts.isEmpty ? 'Kondisi tercatat aman' : parts.join(' • '),
      );
    }

    return map;
  }

  static List<UpcomingVehicleSchedule> buildUpcomingSchedules({
    required Vehicle vehicle,
    required List<VehicleLog> activeLogs,
    DateTime? referenceNow,
  }) {
    final now = referenceNow ?? DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final warnKm = vehicle.vehicleType == 'bike' ? 300 : 500;
    final items = <UpcomingVehicleSchedule>[];

    // 1. Annual Tax (STNK)
    if (vehicle.annualTaxDueDate != null) {
      final due = DateTime.fromMillisecondsSinceEpoch(
        vehicle.annualTaxDueDate!,
      );
      final days = DateTime(
        due.year,
        due.month,
        due.day,
      ).difference(todayStart).inDays;
      final sev = days < 0
          ? ComponentHealthLevel.overdue
          : (days <= 30
                ? ComponentHealthLevel.dueSoon
                : ComponentHealthLevel.healthy);
      items.add(
        UpcomingVehicleSchedule(
          id: 'tax-annual-${vehicle.id}',
          vehicleId: vehicle.id,
          vehicleName: vehicle.name,
          title: 'Pajak Tahunan (STNK)',
          componentKey: 'annual_tax',
          dueDate: due,
          dueOdometerKm: null,
          currentOdometerKm: vehicle.currentOdometerKm,
          severity: sev,
          isTax: true,
          estimatedCostIdr: vehicle.estimatedTaxIdr,
        ),
      );
    }

    // 2. Five-Year Tax (Ganti Plat)
    if (vehicle.fiveYearTaxDueDate != null) {
      final due = DateTime.fromMillisecondsSinceEpoch(
        vehicle.fiveYearTaxDueDate!,
      );
      final days = DateTime(
        due.year,
        due.month,
        due.day,
      ).difference(todayStart).inDays;
      final sev = days < 0
          ? ComponentHealthLevel.overdue
          : (days <= 60
                ? ComponentHealthLevel.dueSoon
                : ComponentHealthLevel.healthy);
      items.add(
        UpcomingVehicleSchedule(
          id: 'tax-5yr-${vehicle.id}',
          vehicleId: vehicle.id,
          vehicleName: vehicle.name,
          title: 'Pajak 5 Tahunan & Ganti Plat',
          componentKey: 'five_year_tax',
          dueDate: due,
          dueOdometerKm: null,
          currentOdometerKm: vehicle.currentOdometerKm,
          severity: sev,
          isTax: true,
          estimatedCostIdr: math.max(vehicle.estimatedTaxIdr, 0),
        ),
      );
    }

    // 3. Active Next Schedules from latest maintenance per component/custom label
    final latestBySlot = <String, VehicleLog>{};
    final sortedMaint =
        activeLogs
            .where((l) => l.logType == 'maintenance' && !l.isScheduleResolved)
            .toList()
          ..sort((a, b) => b.serviceDate.compareTo(a.serviceDate));

    for (final log in sortedMaint) {
      if (log.nextDueDate == null && log.nextDueOdometerKm == null) continue;
      final slotKey = log.componentPoint == 'other'
          ? 'other:${(log.customCategoryLabel ?? log.note).toLowerCase()}'
          : log.componentPoint;
      latestBySlot.putIfAbsent(slotKey, () => log);
    }

    for (final log in latestBySlot.values) {
      final meta = metaForKey(log.componentPoint);
      final dueDt = log.nextDueDate != null
          ? DateTime.fromMillisecondsSinceEpoch(log.nextDueDate!)
          : null;
      final remDays = dueDt != null
          ? DateTime(
              dueDt.year,
              dueDt.month,
              dueDt.day,
            ).difference(todayStart).inDays
          : null;
      final remKm = log.nextDueOdometerKm != null
          ? log.nextDueOdometerKm! - vehicle.currentOdometerKm
          : null;

      var sev = ComponentHealthLevel.healthy;
      if ((remDays != null && remDays < 0) || (remKm != null && remKm <= 0)) {
        sev = ComponentHealthLevel.overdue;
      } else if ((remDays != null && remDays <= 14) ||
          (remKm != null && remKm <= warnKm)) {
        sev = ComponentHealthLevel.dueSoon;
      }

      final label =
          (log.componentPoint == 'other' &&
              log.customCategoryLabel != null &&
              log.customCategoryLabel!.trim().isNotEmpty)
          ? 'Lainnya: ${log.customCategoryLabel}'
          : meta.fullLabel;

      items.add(
        UpcomingVehicleSchedule(
          id: log.id,
          vehicleId: vehicle.id,
          vehicleName: vehicle.name,
          title: label,
          componentKey: log.componentPoint,
          dueDate: dueDt,
          dueOdometerKm: log.nextDueOdometerKm,
          currentOdometerKm: vehicle.currentOdometerKm,
          severity: sev,
          isTax: false,
          estimatedCostIdr: log.totalCostIdr,
        ),
      );
    }

    items.sort((a, b) {
      int rank(ComponentHealthLevel h) => switch (h) {
        ComponentHealthLevel.overdue => 0,
        ComponentHealthLevel.dueSoon => 1,
        ComponentHealthLevel.healthy => 2,
        ComponentHealthLevel.neutral => 3,
      };
      final r = rank(a.severity).compareTo(rank(b.severity));
      if (r != 0) return r;
      final aMs = a.dueDate?.millisecondsSinceEpoch ?? 9999999999999;
      final bMs = b.dueDate?.millisecondsSinceEpoch ?? 9999999999999;
      return aMs.compareTo(bMs);
    });

    return items;
  }
}
