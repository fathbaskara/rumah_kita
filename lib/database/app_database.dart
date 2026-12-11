import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Wallets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get walletType => text().withDefault(const Constant('cash'))();
  IntColumn get initialBalanceIdr => integer().withDefault(const Constant(0))();
  TextColumn get colorHex => text().withDefault(const Constant('#0F766E'))();
  TextColumn get ownerRole =>
      text().withDefault(const Constant('Bersama'))(); // 'Suami' | 'Istri' | 'Bersama'
  IntColumn get creditLimitIdr => integer().withDefault(const Constant(0))();
  IntColumn get statementDay => integer().nullable()();
  IntColumn get dueDay => integer().nullable()();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FinanceTransaction')
class Transactions extends Table {
  TextColumn get id => text()();
  TextColumn get type => text()(); // 'income' | 'expense'
  IntColumn get amountIdr => integer()();
  TextColumn get category => text()();
  TextColumn get walletId => text()();
  IntColumn get transactionDate => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
  TextColumn get linkedSourceType => text().nullable()(); // 'vehicle_log'
  TextColumn get linkedSourceId => text().nullable()();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Assets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()();
  TextColumn get roomLocation => text()();
  IntColumn get purchaseDate => integer()();
  IntColumn get purchasePriceIdr => integer().withDefault(const Constant(0))();
  IntColumn get expectedQty => integer().withDefault(const Constant(1))();
  IntColumn get lastActualQty => integer().withDefault(const Constant(1))();
  TextColumn get condition =>
      text().withDefault(const Constant('baik'))(); // baik|perlu_perbaikan|rusak|hilang
  IntColumn get lastOpnameAt => integer().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class StockOpnameSessions extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get sessionDate => integer()();
  TextColumn get roomFilter => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('draft'))(); // draft|completed
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class StockOpnameItems extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text()();
  TextColumn get assetId => text()();
  IntColumn get expectedQty => integer()();
  IntColumn get actualQty => integer()();
  TextColumn get condition => text().withDefault(const Constant('baik'))();
  BoolColumn get isChecked => boolean().withDefault(const Constant(false))();
  IntColumn get checkedAt => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Vehicles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get vehicleType => text()(); // 'bike' | 'car'
  TextColumn get plateNumber => text()();
  TextColumn get brandModel => text()();
  IntColumn get year => integer().withDefault(const Constant(2024))();
  IntColumn get initialOdometerKm => integer().withDefault(const Constant(0))();
  IntColumn get currentOdometerKm => integer().withDefault(const Constant(0))();
  IntColumn get annualTaxDueDate => integer().nullable()();
  IntColumn get fiveYearTaxDueDate => integer().nullable()();
  IntColumn get estimatedTaxIdr => integer().withDefault(const Constant(0))();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class VehicleLogs extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId => text()();
  TextColumn get logType => text()(); // 'fuel' | 'maintenance' | 'tax'
  // Fixed 2D points: 'front_tire', 'rear_tire', 'engine', 'oil', 'brake_battery'
  // Outside fixed points: 'other', 'fuel', 'annual_tax', 'five_year_tax'
  TextColumn get componentPoint => text()();
  TextColumn get customCategoryLabel => text().nullable()();
  IntColumn get serviceDate => integer()();
  IntColumn get odometerKm => integer()();
  RealColumn get fuelLitres => real().nullable()();
  IntColumn get pricePerLitreIdr => integer().nullable()();
  BoolColumn get isFullTank => boolean().withDefault(const Constant(true))();
  RealColumn get calculatedKmPerLitre => real().nullable()();
  IntColumn get totalCostIdr => integer().withDefault(const Constant(0))();
  TextColumn get walletId => text().nullable()();
  IntColumn get nextDueDate => integer().nullable()();
  IntColumn get nextDueOdometerKm => integer().nullable()();
  RealColumn get nextDueEngineHours => real().nullable()();
  RealColumn get oilTopUpLitres => real().nullable()();
  TextColumn get oilLevelStatus => text().nullable()();
  BoolColumn get isScheduleResolved =>
      boolean().withDefault(const Constant(false))();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class VehicleTrips extends Table {
  TextColumn get id => text()();
  TextColumn get vehicleId => text()();
  IntColumn get startTime => integer()();
  IntColumn get endTime => integer()();
  IntColumn get durationSeconds => integer()();
  IntColumn get movingSeconds => integer()();
  IntColumn get idleSeconds => integer()();
  RealColumn get distanceKm => real()();
  RealColumn get avgSpeedKmh => real()();
  RealColumn get maxSpeedKmh => real()();
  IntColumn get odometerStartKm => integer()();
  IntColumn get odometerEndKm => integer()();
  TextColumn get routePointsJson => text().withDefault(const Constant('[]'))();
  RealColumn get engineWearFactor => real().withDefault(const Constant(1.0))();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class InstallmentPlans extends Table {
  TextColumn get id => text()();
  TextColumn get walletId => text()();
  TextColumn get title => text()();
  IntColumn get principalAmountIdr => integer()();
  IntColumn get monthlyAmountIdr => integer()();
  IntColumn get totalMonths => integer()();
  IntColumn get paidMonths => integer().withDefault(const Constant(0))();
  IntColumn get startDate => integer()();
  IntColumn get firstDueDate => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class InstallmentPayments extends Table {
  TextColumn get id => text()();
  TextColumn get planId => text()();
  IntColumn get installmentNumber => integer()();
  IntColumn get dueDate => integer()();
  IntColumn get amountIdr => integer()();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();
  IntColumn get paidAt => integer().nullable()();
  TextColumn get paymentTxId => text().nullable()();

  // Sync & HLC columns
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  TextColumn get hlc => text()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class PrayerAlarmConfigs extends Table {
  TextColumn get prayerKey =>
      text()(); // 'fajr' | 'sunrise' | 'dhuhr' | 'asr' | 'maghrib' | 'isha'
  BoolColumn get isEnabled => boolean().withDefault(const Constant(false))();
  IntColumn get offsetMinutes =>
      integer().withDefault(const Constant(-10))(); // -10 = 10 min before Adzan
  BoolColumn get vibrate => boolean().withDefault(const Constant(true))();
  BoolColumn get soundEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {prayerKey};
}

class SyncHistoryLogs extends Table {
  TextColumn get id => text()();
  TextColumn get peerDeviceId => text()();
  TextColumn get peerName => text()();
  TextColumn get peerRole => text()();
  IntColumn get syncedAt => integer()();
  IntColumn get sentCount => integer()();
  IntColumn get receivedCount => integer()();
  TextColumn get lastPeerHlc => text()();
  TextColumn get syncMethod => text()();
  TextColumn get summary => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Wallets,
    Transactions,
    Assets,
    StockOpnameSessions,
    StockOpnameItems,
    Vehicles,
    VehicleLogs,
    VehicleTrips,
    InstallmentPlans,
    InstallmentPayments,
    PrayerAlarmConfigs,
    SyncHistoryLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  factory AppDatabase.inMemory() {
    return AppDatabase(NativeDatabase.memory());
  }

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await seedDefaults();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(wallets, wallets.creditLimitIdr);
        await m.addColumn(wallets, wallets.statementDay);
        await m.addColumn(wallets, wallets.dueDay);
        await m.addColumn(vehicleLogs, vehicleLogs.nextDueEngineHours);
        await m.addColumn(vehicleLogs, vehicleLogs.oilTopUpLitres);
        await m.addColumn(vehicleLogs, vehicleLogs.oilLevelStatus);
        await m.createTable(vehicleTrips);
        await m.createTable(installmentPlans);
        await m.createTable(installmentPayments);
      }
      if (from < 3) {
        await m.addColumn(vehicles, vehicles.initialOdometerKm);
      }
      if (from < 4) {
        await m.addColumn(wallets, wallets.ownerRole);
        await customStatement(
          "UPDATE wallets SET owner_role = 'Suami' WHERE id = 'wallet-default-suami'",
        );
        await customStatement(
          "UPDATE wallets SET owner_role = 'Istri' WHERE id = 'wallet-default-istri'",
        );
      }
    },
  );

  /// Seeds deterministic default wallets (so Husband & Wife fresh installs
  /// share identical default wallet IDs before first sync) and default prayer configs.
  Future<void> seedDefaults() async {
    const baselineEpoch = 1704067200000; // 2024-01-01T00:00:00Z baseline
    const baselineHlc = '001704067200000-0000-seed';

    final defaultWallets = [
      const WalletsCompanion(
        id: Value('wallet-default-tunai'),
        name: Value('Tunai Rumah'),
        walletType: Value('cash'),
        initialBalanceIdr: Value(0),
        colorHex: Value('#0F766E'),
        ownerRole: Value('Bersama'),
        createdAt: Value(baselineEpoch),
        updatedAt: Value(baselineEpoch),
        hlc: Value(baselineHlc),
        authorId: Value('system'),
        authorName: Value('Sistem'),
        isDeleted: Value(false),
      ),
      const WalletsCompanion(
        id: Value('wallet-default-suami'),
        name: Value('Rekening Suami'),
        walletType: Value('bank'),
        initialBalanceIdr: Value(0),
        colorHex: Value('#1D4ED8'),
        ownerRole: Value('Suami'),
        createdAt: Value(baselineEpoch),
        updatedAt: Value(baselineEpoch),
        hlc: Value(baselineHlc),
        authorId: Value('system'),
        authorName: Value('Sistem'),
        isDeleted: Value(false),
      ),
      const WalletsCompanion(
        id: Value('wallet-default-istri'),
        name: Value('Rekening Istri'),
        walletType: Value('bank'),
        initialBalanceIdr: Value(0),
        colorHex: Value('#BE185D'),
        ownerRole: Value('Istri'),
        createdAt: Value(baselineEpoch),
        updatedAt: Value(baselineEpoch),
        hlc: Value(baselineHlc),
        authorId: Value('system'),
        authorName: Value('Sistem'),
        isDeleted: Value(false),
      ),
      const WalletsCompanion(
        id: Value('wallet-default-bersama'),
        name: Value('Tabungan Bersama'),
        walletType: Value('savings'),
        initialBalanceIdr: Value(0),
        colorHex: Value('#7C3AED'),
        ownerRole: Value('Bersama'),
        createdAt: Value(baselineEpoch),
        updatedAt: Value(baselineEpoch),
        hlc: Value(baselineHlc),
        authorId: Value('system'),
        authorName: Value('Sistem'),
        isDeleted: Value(false),
      ),
    ];

    for (final w in defaultWallets) {
      await into(wallets).insertOnConflictUpdate(w);
    }

    const prayerKeys = ['fajr', 'sunrise', 'dhuhr', 'asr', 'maghrib', 'isha'];
    for (final key in prayerKeys) {
      await into(prayerAlarmConfigs).insert(
        PrayerAlarmConfigsCompanion.insert(
          prayerKey: key,
          isEnabled: const Value(false),
          offsetMinutes: const Value(-10),
          vibrate: const Value(true),
          soundEnabled: const Value(true),
          updatedAt: baselineEpoch,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  /// Finds the maximum HLC across all syncable tables to seed the local HLC clock on startup.
  Future<String?> findMaxHlc() async {
    const tables = [
      'wallets',
      'transactions',
      'assets',
      'stock_opname_sessions',
      'stock_opname_items',
      'vehicles',
      'vehicle_logs',
      'vehicle_trips',
      'installment_plans',
      'installment_payments',
    ];
    String? maxVal;
    for (final tbl in tables) {
      final row = await customSelect(
        'SELECT MAX(hlc) AS max_hlc FROM $tbl',
      ).getSingleOrNull();
      final candidate = row?.readNullable<String>('max_hlc');
      if (candidate != null &&
          candidate.isNotEmpty &&
          (maxVal == null || candidate.compareTo(maxVal) > 0)) {
        maxVal = candidate;
      }
    }
    return maxVal;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'rumah_kita.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
