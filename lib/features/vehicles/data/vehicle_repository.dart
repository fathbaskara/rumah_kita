import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/profile/device_profile.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sync/hlc_clock.dart';
import '../../../database/app_database.dart';
import '../../finance/data/finance_repository.dart';
import '../domain/vehicle_calculator_service.dart';

class VehicleRepository {
  final AppDatabase _db;
  final HlcClock _hlc;
  final FinanceRepository _financeRepo;
  final DeviceProfile Function() _readProfile;
  final Uuid _uuid = const Uuid();

  VehicleRepository({
    required AppDatabase db,
    required HlcClock hlc,
    required FinanceRepository financeRepo,
    required DeviceProfile Function() readProfile,
  }) : _db = db,
       _hlc = hlc,
       _financeRepo = financeRepo,
       _readProfile = readProfile;

  Stream<List<Vehicle>> watchActiveVehicles() {
    return (_db.select(_db.vehicles)
          ..where((v) => v.isDeleted.equals(false))
          ..orderBy([(v) => OrderingTerm.asc(v.createdAt)]))
        .watch();
  }

  Stream<Vehicle?> watchVehicleById(String vehicleId) {
    return (_db.select(_db.vehicles)
          ..where((v) => v.id.equals(vehicleId) & v.isDeleted.equals(false)))
        .watchSingleOrNull();
  }

  Stream<List<VehicleLog>> watchLogsForVehicle(String vehicleId) {
    return (_db.select(_db.vehicleLogs)
          ..where(
            (l) => l.vehicleId.equals(vehicleId) & l.isDeleted.equals(false),
          )
          ..orderBy([
            (l) => OrderingTerm.desc(l.serviceDate),
            (l) => OrderingTerm.desc(l.odometerKm),
            (l) => OrderingTerm.desc(l.createdAt),
          ]))
        .watch();
  }

  Stream<List<VehicleLog>> watchAllActiveVehicleLogs() {
    return (_db.select(_db.vehicleLogs)
          ..where((l) => l.isDeleted.equals(false))
          ..orderBy([(l) => OrderingTerm.desc(l.serviceDate)]))
        .watch();
  }

  Stream<List<VehicleTrip>> watchTripsForVehicle(String vehicleId) {
    return (_db.select(_db.vehicleTrips)
          ..where(
            (t) => t.vehicleId.equals(vehicleId) & t.isDeleted.equals(false),
          )
          ..orderBy([(t) => OrderingTerm.desc(t.startTime)]))
        .watch();
  }

  Future<String> saveVehicleTrip({
    required String vehicleId,
    required DateTime startTime,
    required DateTime endTime,
    required int durationSeconds,
    required int movingSeconds,
    required int idleSeconds,
    required double distanceKm,
    required double avgSpeedKmh,
    required double maxSpeedKmh,
    required int odometerStartKm,
    required String routePointsJson,
    required double engineWearFactor,
    String note = '',
    bool updateVehicleOdometer = true,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    final tripId = _uuid.v4();
    final odoEnd = odometerStartKm + distanceKm.round();

    await _db.transaction(() async {
      await _db
          .into(_db.vehicleTrips)
          .insert(
            VehicleTripsCompanion.insert(
              id: tripId,
              vehicleId: vehicleId,
              startTime: startTime.millisecondsSinceEpoch,
              endTime: endTime.millisecondsSinceEpoch,
              durationSeconds: durationSeconds,
              movingSeconds: movingSeconds,
              idleSeconds: idleSeconds,
              distanceKm: distanceKm,
              avgSpeedKmh: avgSpeedKmh,
              maxSpeedKmh: maxSpeedKmh,
              odometerStartKm: odometerStartKm,
              odometerEndKm: odoEnd,
              routePointsJson: Value(routePointsJson),
              engineWearFactor: Value(engineWearFactor),
              note: Value(note.trim()),
              createdAt: nowMs,
              updatedAt: nowMs,
              hlc: _hlc.now(),
              authorId: profile.deviceId,
              authorName: profile.displayName,
            ),
          );

      if (updateVehicleOdometer && odoEnd > odometerStartKm) {
        final v = await (_db.select(
          _db.vehicles,
        )..where((x) => x.id.equals(vehicleId))).getSingleOrNull();
        if (v != null && odoEnd > v.currentOdometerKm) {
          await (_db.update(
            _db.vehicles,
          )..where((x) => x.id.equals(vehicleId))).write(
            VehiclesCompanion(
              currentOdometerKm: Value(odoEnd),
              updatedAt: Value(nowMs),
              hlc: Value(_hlc.now()),
            ),
          );
        }
      }
    });
    return tripId;
  }

  Future<void> softDeleteVehicleTrip(String tripId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    await (_db.update(
      _db.vehicleTrips,
    )..where((t) => t.id.equals(tripId))).write(
      VehicleTripsCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(nowMs),
        hlc: Value(_hlc.now()),
        authorId: Value(profile.deviceId),
        authorName: Value(profile.displayName),
      ),
    );
  }

  Future<String> saveVehicle({
    String? id,
    required String name,
    required String vehicleType, // 'bike' | 'car'
    required String plateNumber,
    required String brandModel,
    required int year,
    required int currentOdometerKm,
    int? initialOdometerKm,
    DateTime? annualTaxDueDate,
    DateTime? fiveYearTaxDueDate,
    int estimatedTaxIdr = 0,
    String note = '',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();
    final vId = id ?? _uuid.v4();

    final existing = await (_db.select(
      _db.vehicles,
    )..where((v) => v.id.equals(vId))).getSingleOrNull();

    if (existing != null) {
      await (_db.update(_db.vehicles)..where((v) => v.id.equals(vId))).write(
        VehiclesCompanion(
          name: Value(name.trim()),
          vehicleType: Value(vehicleType),
          plateNumber: Value(plateNumber.trim().toUpperCase()),
          brandModel: Value(brandModel.trim()),
          year: Value(year),
          initialOdometerKm: Value(initialOdometerKm ?? currentOdometerKm),
          currentOdometerKm: Value(currentOdometerKm),
          annualTaxDueDate: Value(annualTaxDueDate?.millisecondsSinceEpoch),
          fiveYearTaxDueDate: Value(fiveYearTaxDueDate?.millisecondsSinceEpoch),
          estimatedTaxIdr: Value(estimatedTaxIdr),
          note: Value(note.trim()),
          updatedAt: Value(nowMs),
          hlc: Value(hlc),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
          isDeleted: const Value(false),
        ),
      );
      await recomputeVehicleMetrics(vId);
      return vId;
    }

    await _db
        .into(_db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: vId,
            name: name.trim(),
            vehicleType: vehicleType,
            plateNumber: plateNumber.trim().toUpperCase(),
            brandModel: brandModel.trim(),
            year: Value(year),
            initialOdometerKm: Value(initialOdometerKm ?? currentOdometerKm),
            currentOdometerKm: Value(currentOdometerKm),
            annualTaxDueDate: Value(annualTaxDueDate?.millisecondsSinceEpoch),
            fiveYearTaxDueDate: Value(
              fiveYearTaxDueDate?.millisecondsSinceEpoch,
            ),
            estimatedTaxIdr: Value(estimatedTaxIdr),
            note: Value(note.trim()),
            createdAt: nowMs,
            updatedAt: nowMs,
            hlc: hlc,
            authorId: profile.deviceId,
            authorName: profile.displayName,
          ),
        );
    return vId;
  }

  Future<void> softDeleteVehicle(String vehicleId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    await (_db.update(
      _db.vehicles,
    )..where((v) => v.id.equals(vehicleId))).write(
      VehiclesCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(nowMs),
        hlc: Value(_hlc.now()),
        authorId: Value(profile.deviceId),
        authorName: Value(profile.displayName),
      ),
    );
  }

  /// Records Fuel fill-up, 2D Component Maintenance (or 'other'), or Tax payment,
  /// recalculates chronological `km/L` & odometer, and auto-syncs to Spending!
  Future<String> saveVehicleLog({
    String? id,
    required String vehicleId,
    required String logType, // 'fuel' | 'maintenance' | 'tax'
    required String componentPoint,
    String? customCategoryLabel,
    required DateTime serviceDate,
    required int odometerKm,
    double? fuelLitres,
    int? pricePerLitreIdr,
    bool isFullTank = true,
    required int totalCostIdr,
    String? walletId,
    DateTime? nextDueDate,
    int? nextDueOdometerKm,
    double? nextDueEngineHours,
    double? oilTopUpLitres,
    String? oilLevelStatus,
    String note = '',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    final logId = id ?? _uuid.v4();

    await _db.transaction(() async {
      final vehicle = await (_db.select(
        _db.vehicles,
      )..where((v) => v.id.equals(vehicleId))).getSingleOrNull();
      if (vehicle == null) return;

      // Mark older schedules on the exact same maintenance point as resolved when a newer service is logged
      if (logType == 'maintenance' && componentPoint != 'other') {
        await (_db.update(_db.vehicleLogs)..where(
              (l) =>
                  l.vehicleId.equals(vehicleId) &
                  l.componentPoint.equals(componentPoint) &
                  l.id.isNotValue(logId) &
                  l.serviceDate.isSmallerOrEqualValue(
                    serviceDate.millisecondsSinceEpoch,
                  ),
            ))
            .write(
              const VehicleLogsCompanion(isScheduleResolved: Value(true)),
            );
      }

      final existing = await (_db.select(
        _db.vehicleLogs,
      )..where((l) => l.id.equals(logId))).getSingleOrNull();

      if (existing != null) {
        await (_db.update(
          _db.vehicleLogs,
        )..where((l) => l.id.equals(logId))).write(
          VehicleLogsCompanion(
            logType: Value(logType),
            componentPoint: Value(componentPoint),
            customCategoryLabel: Value(customCategoryLabel?.trim()),
            serviceDate: Value(serviceDate.millisecondsSinceEpoch),
            odometerKm: Value(odometerKm),
            fuelLitres: Value(fuelLitres),
            pricePerLitreIdr: Value(pricePerLitreIdr),
            isFullTank: Value(isFullTank),
            totalCostIdr: Value(totalCostIdr),
            walletId: Value(walletId),
            nextDueDate: Value(nextDueDate?.millisecondsSinceEpoch),
            nextDueOdometerKm: Value(nextDueOdometerKm),
            nextDueEngineHours: Value(nextDueEngineHours),
            oilTopUpLitres: Value(oilTopUpLitres),
            oilLevelStatus: Value(oilLevelStatus),
            note: Value(note.trim()),
            updatedAt: Value(nowMs),
            hlc: Value(_hlc.now()),
            authorId: Value(profile.deviceId),
            authorName: Value(profile.displayName),
            isDeleted: const Value(false),
          ),
        );
      } else {
        await _db
            .into(_db.vehicleLogs)
            .insert(
              VehicleLogsCompanion.insert(
                id: logId,
                vehicleId: vehicleId,
                logType: logType,
                componentPoint: componentPoint,
                customCategoryLabel: Value(customCategoryLabel?.trim()),
                serviceDate: serviceDate.millisecondsSinceEpoch,
                odometerKm: odometerKm,
                fuelLitres: Value(fuelLitres),
                pricePerLitreIdr: Value(pricePerLitreIdr),
                isFullTank: Value(isFullTank),
                totalCostIdr: Value(totalCostIdr),
                walletId: Value(walletId),
                nextDueDate: Value(nextDueDate?.millisecondsSinceEpoch),
                nextDueOdometerKm: Value(nextDueOdometerKm),
                nextDueEngineHours: Value(nextDueEngineHours),
                oilTopUpLitres: Value(oilTopUpLitres),
                oilLevelStatus: Value(oilLevelStatus),
                note: Value(note.trim()),
                createdAt: nowMs,
                updatedAt: nowMs,
                hlc: _hlc.now(),
                authorId: profile.deviceId,
                authorName: profile.displayName,
              ),
            );
      }

      // Advance vehicle tax due date when a tax payment includes nextDueDate
      if (logType == 'tax' && nextDueDate != null) {
        await (_db.update(
          _db.vehicles,
        )..where((v) => v.id.equals(vehicleId))).write(
          VehiclesCompanion(
            annualTaxDueDate: componentPoint == 'annual_tax'
                ? Value(nextDueDate.millisecondsSinceEpoch)
                : const Value.absent(),
            fiveYearTaxDueDate: componentPoint == 'five_year_tax'
                ? Value(nextDueDate.millisecondsSinceEpoch)
                : const Value.absent(),
            updatedAt: Value(nowMs),
            hlc: Value(_hlc.now()),
          ),
        );
      }

      await recomputeVehicleMetrics(vehicleId);

      // Automatically link to Household Spending (Keuangan)
      final expenseCategory = switch (logType) {
        'fuel' => 'BBM Kendaraan',
        'tax' => 'Pajak Kendaraan',
        _ => 'Servis Kendaraan',
      };
      final pointLabel =
          (componentPoint == 'other' &&
              customCategoryLabel != null &&
              customCategoryLabel.trim().isNotEmpty)
          ? customCategoryLabel.trim()
          : VehicleCalculatorService.metaForKey(componentPoint).fullLabel;
      final autoNote =
          '[${vehicle.name}] $pointLabel${note.trim().isNotEmpty ? ' — ${note.trim()}' : ''}';

      await _financeRepo.syncLinkedVehicleExpense(
        vehicleLogId: logId,
        amountIdr: totalCostIdr,
        category: expenseCategory,
        walletId: walletId,
        serviceDate: serviceDate,
        descriptionNote: autoNote,
      );
    });

    return logId;
  }

  Future<void> softDeleteVehicleLog(String logId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();

    final existing = await (_db.select(
      _db.vehicleLogs,
    )..where((l) => l.id.equals(logId))).getSingleOrNull();
    if (existing == null) return;

    await _db.transaction(() async {
      await (_db.update(
        _db.vehicleLogs,
      )..where((l) => l.id.equals(logId))).write(
        VehicleLogsCompanion(
          isDeleted: const Value(true),
          updatedAt: Value(nowMs),
          hlc: Value(_hlc.now()),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
        ),
      );

      await _financeRepo.syncLinkedVehicleExpense(
        vehicleLogId: logId,
        amountIdr: 0,
        category: 'Servis Kendaraan',
        walletId: existing.walletId,
        serviceDate: DateTime.fromMillisecondsSinceEpoch(existing.serviceDate),
        descriptionNote: '',
        forceDelete: true,
      );

      await recomputeVehicleMetrics(existing.vehicleId);
    });
  }

  /// Recomputes `calculatedKmPerLitre` on all fuel entries and updates
  /// `vehicle.currentOdometerKm` (also called after Husband-Wife chronological sync).
  Future<void> recomputeVehicleMetrics(String vehicleId) async {
    final vehicle = await (_db.select(
      _db.vehicles,
    )..where((v) => v.id.equals(vehicleId))).getSingleOrNull();
    if (vehicle == null) return;

    final activeLogs = await (_db.select(
      _db.vehicleLogs,
    )..where((l) => l.vehicleId.equals(vehicleId) & l.isDeleted.equals(false)))
        .get();

    final activeTrips = await (_db.select(
      _db.vehicleTrips,
    )..where((t) => t.vehicleId.equals(vehicleId) & t.isDeleted.equals(false)))
        .get();

    final calc = VehicleCalculatorService.recalculateFuelAndOdometer(
      vehicle: vehicle,
      activeLogs: activeLogs,
      activeTrips: activeTrips,
    );

    for (final entry in calc.kmPerLitreByLogId.entries) {
      await (_db.update(
        _db.vehicleLogs,
      )..where((l) => l.id.equals(entry.key))).write(
        VehicleLogsCompanion(calculatedKmPerLitre: Value(entry.value)),
      );
    }

    if (calc.latestOdometerKm != vehicle.currentOdometerKm) {
      await (_db.update(
        _db.vehicles,
      )..where((v) => v.id.equals(vehicleId))).write(
        VehiclesCompanion(currentOdometerKm: Value(calc.latestOdometerKm)),
      );
    }
  }

  Future<void> recomputeAllVehiclesAfterSync() async {
    final allVehicles = await (_db.select(
      _db.vehicles,
    )..where((v) => v.isDeleted.equals(false))).get();
    for (final v in allVehicles) {
      await recomputeVehicleMetrics(v.id);
    }
  }
}

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final hlc = ref.watch(hlcClockProvider);
  final financeRepo = ref.watch(financeRepositoryProvider);
  return VehicleRepository(
    db: db,
    hlc: hlc,
    financeRepo: financeRepo,
    readProfile: () => ref.read(deviceProfileProvider),
  );
});
