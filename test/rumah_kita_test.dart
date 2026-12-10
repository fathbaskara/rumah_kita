import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_kita/core/sync/hlc_clock.dart';
import 'package:rumah_kita/database/app_database.dart';
import 'package:rumah_kita/features/finance/data/finance_repository.dart';
import 'package:rumah_kita/features/prayer/domain/offline_prayer_calculator.dart';
import 'package:rumah_kita/features/sync/domain/chronological_merge_engine.dart';
import 'package:rumah_kita/features/sync/domain/external_import_service.dart';
import 'package:rumah_kita/features/sync/services/lan_sync_service.dart';
import 'package:rumah_kita/features/vehicles/data/vehicle_repository.dart';
import 'package:rumah_kita/features/vehicles/domain/vehicle_calculator_service.dart';
import 'package:rumah_kita/core/profile/device_profile.dart';

DeviceProfile _p(String id, String role) => DeviceProfile(
  deviceId: id,
  role: role,
  displayName: role,
  pairingCode: '1',
  selectedCityId: 'jakarta',
  latitude: -6.2,
  longitude: 106.8,
  prayerMethod: 'kemenag',
  ihtiyathMinutes: 2,
);

class Phone {
  final AppDatabase db = AppDatabase.inMemory();
  late final HlcClock hlc;
  late final FinanceRepository finance;
  late final VehicleRepository vehicles;
  late final ChronologicalMergeEngine engine;
  final DeviceProfile profile;

  Phone(String id, String role) : profile = _p(id, role) {
    hlc = HlcClock(nodeId: id);
    finance = FinanceRepository(db: db, hlc: hlc, readProfile: () => profile);
    vehicles = VehicleRepository(
      db: db,
      hlc: hlc,
      financeRepo: finance,
      readProfile: () => profile,
    );
    engine = ChronologicalMergeEngine(db, hlc);
  }

  Future<Map<String, dynamic>> export() =>
      engine.exportPayload(deviceId: profile.deviceId, name: profile.displayName, role: profile.role);
}

void main() {
  test('two offline phones merge chronologically and idempotently', () async {
    final a = Phone('hpsuami', 'Suami');
    final b = Phone('hpistri', 'Istri');

    await a.finance.saveTransaction(
      type: 'expense', amountIdr: 50000, category: 'BBM Kendaraan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 1, 8),
    );
    await b.finance.saveTransaction(
      type: 'expense', amountIdr: 120000, category: 'Belanja Dapur & Makan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 1, 8, 30),
    );
    await b.finance.saveTransaction(
      type: 'income', amountIdr: 5000000, category: 'Gaji Utama',
      walletId: 'wallet-default-istri',
      transactionDate: DateTime(2026, 12, 1, 10),
    );

    final pa = await a.export();
    final pb = await b.export();
    final r1 = await a.engine.applyPayload(pb);
    final r2 = await b.engine.applyPayload(pa);
    expect(r1.inserted, 2);
    expect(r2.inserted, 1);

    Future<List<String>> order(Phone p) async => (await (p.db.select(p.db.transactions)
          ..orderBy([(t) => OrderingTerm.asc(t.transactionDate)])).get())
        .map((t) => '${t.id}:${t.amountIdr}').toList();
    expect(await order(a), await order(b));
    expect((await order(a)).length, 3);

    // idempotent
    final again = await a.engine.applyPayload(await b.export());
    expect(again.inserted + again.updated, 0);

    // delete on one phone propagates (tombstone)
    final victim = (await a.db.select(a.db.transactions).get()).first;
    await a.finance.softDeleteTransaction(victim.id);
    await b.engine.applyPayload(await a.export());
    final onB = await (b.db.select(b.db.transactions)
          ..where((t) => t.id.equals(victim.id))).getSingle();
    expect(onB.isDeleted, true);
  });

  test('fuel km/L, odometer and linked expense', () async {
    final a = Phone('hpsuami', 'Suami');
    final vid = await a.vehicles.saveVehicle(
      name: 'Vario', vehicleType: 'bike', plateNumber: 'B1', brandModel: 'x',
      year: 2022, currentOdometerKm: 10000,
    );
    await a.vehicles.saveVehicleLog(
      vehicleId: vid, logType: 'fuel', componentPoint: 'fuel',
      serviceDate: DateTime(2026, 12, 1), odometerKm: 10000,
      fuelLitres: 4, totalCostIdr: 40000,
    );
    final id2 = await a.vehicles.saveVehicleLog(
      vehicleId: vid, logType: 'fuel', componentPoint: 'fuel',
      serviceDate: DateTime(2026, 12, 5), odometerKm: 10180,
      fuelLitres: 4.5, totalCostIdr: 45000,
    );
    final log = await (a.db.select(a.db.vehicleLogs)..where((l) => l.id.equals(id2))).getSingle();
    expect(log.calculatedKmPerLitre, closeTo(40.0, 0.001));
    final v = await (a.db.select(a.db.vehicles)).getSingle();
    expect(v.currentOdometerKm, 10180);
    final tx = await (a.db.select(a.db.transactions)
          ..where((t) => t.linkedSourceId.equals(id2))).getSingle();
    expect(tx.amountIdr, 45000);
    expect(tx.category, 'BBM Kendaraan');
  });

  test('Kemenag prayer times Jakarta plausible; alarm offset', () {
    final slots = OfflinePrayerCalculator.timesFor(
      lat: -6.2088, lng: 106.8456, date: DateTime(2026, 12, 8),
    );
    final fajr = slots.first.time.toUtc().add(const Duration(hours: 7));
    final dhuhr = slots[2].time.toUtc().add(const Duration(hours: 7));
    expect(fajr.hour, 4);
    expect(dhuhr.hour, 11);
    final alarm = OfflinePrayerCalculator.alarmTime(slots[2].time, -10);
    expect(slots[2].time.difference(alarm).inMinutes, 10);
  });

  test('Jakarta traffic engine hours trigger oil change before km limit', () async {
    final a = Phone('hpsuami', 'Suami');
    final vid = await a.vehicles.saveVehicle(
      name: 'Vario Jakarta', vehicleType: 'bike', plateNumber: 'B1234',
      brandModel: 'Honda', year: 2023, currentOdometerKm: 10000,
    );
    await a.vehicles.saveVehicleLog(
      vehicleId: vid, logType: 'maintenance', componentPoint: 'oil',
      serviceDate: DateTime(2026, 12, 1, 7), odometerKm: 10000,
      totalCostIdr: 80000, nextDueOdometerKm: 12000, nextDueEngineHours: 10.0,
    );
    // 10 hours on road with 70% idle -> effective wear = 10 * (1 + 0.42) = 14.2h > 10h
    // even though distance is only 80 km (far below 12000 km!)
    await a.vehicles.saveVehicleTrip(
      vehicleId: vid,
      startTime: DateTime(2026, 12, 2, 7),
      endTime: DateTime(2026, 12, 2, 17),
      durationSeconds: 36000,
      movingSeconds: 10800,
      idleSeconds: 25200,
      distanceKm: 80.0,
      avgSpeedKmh: 8.0,
      maxSpeedKmh: 35.0,
      odometerStartKm: 10000,
      routePointsJson: '[]',
      engineWearFactor: 1.42,
    );

    final v = await (a.db.select(a.db.vehicles)..where((x) => x.id.equals(vid))).getSingle();
    final logs = await (a.db.select(a.db.vehicleLogs)..where((x) => x.vehicleId.equals(vid))).get();
    final trips = await (a.db.select(a.db.vehicleTrips)..where((x) => x.vehicleId.equals(vid))).get();

    final statuses = VehicleCalculatorService.evaluate2DPointStatuses(
      vehicle: v, activeLogs: logs, activeTrips: trips,
    );
    expect(statuses['oil']!.health, ComponentHealthLevel.overdue);
    expect(v.currentOdometerKm, 10080);
  });

  test('CC/PayLater installment plan, limit restoration & 2-phone sync', () async {
    final a = Phone('hpsuami', 'Suami');
    final b = Phone('hpistri', 'Istri');

    await a.finance.saveWallet(
      id: 'wallet-paylater-1', name: 'SPayLater', walletType: 'paylater',
      initialBalanceIdr: 0, creditLimitIdr: 5000000, statementDay: 20, dueDay: 5,
    );
    final planId = await a.finance.createInstallmentPlan(
      creditWalletId: 'wallet-paylater-1',
      title: 'Kulkas Baru',
      category: 'Rumah & Kebersihan',
      principalAmountIdr: 3000000,
      totalMonths: 3,
      startDate: DateTime(2026, 12, 1),
    );

    // Verify limit reduced by 3,000,000 -> remaining 2,000,000
    var wallets = await a.finance.watchWalletsWithBalances().first;
    var pl = wallets.firstWhere((w) => w.wallet.id == 'wallet-paylater-1');
    expect(pl.usedCreditIdr, 3000000);
    expect(pl.remainingLimitIdr, 2000000);

    // Pay installment 1/3 (1,000,000) from Rekening Suami
    final plans = await a.finance.watchActiveInstallmentPlans().first;
    final detail = plans.firstWhere((p) => p.plan.id == planId);
    await a.finance.payInstallment(
      plan: detail.plan,
      payment: detail.nextUnpaid!,
      sourceCashWalletId: 'wallet-default-suami',
    );

    wallets = await a.finance.watchWalletsWithBalances().first;
    pl = wallets.firstWhere((w) => w.wallet.id == 'wallet-paylater-1');
    expect(pl.usedCreditIdr, 2000000);
    expect(pl.remainingLimitIdr, 3000000);

    // Sync to Wife's phone and verify installment plan & payments arrived
    await b.engine.applyPayload(await a.export());
    final bPlans = await b.finance.watchActiveInstallmentPlans().first;
    expect(bPlans.length, 1);
    expect(bPlans.first.plan.paidMonths, 1);
  });

  test('Drift watch stream refreshes immediately after applyPayload', () async {
    final a = Phone('hpsuami', 'Suami');
    final b = Phone('hpistri', 'Istri');

    final emittedCounts = <int>[];
    final sub = a.finance
        .watchTransactionsForMonth(year: 2026, month: 12)
        .listen((txs) => emittedCounts.add(txs.length));

    await Future<void>.delayed(const Duration(milliseconds: 40));
    expect(emittedCounts.last, 0);

    await b.finance.saveTransaction(
      type: 'expense',
      amountIdr: 75000,
      category: 'Belanja Dapur & Makan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 9, 10),
    );
    await a.engine.applyPayload(await b.export());
    await Future<void>.delayed(const Duration(milliseconds: 60));

    expect(emittedCounts.last, 1);
    await sub.cancel();
  });

  test('2-way LanSyncService HTTP loopback sync updates both Host and Client', () async {
    final hostPhone = Phone('hpsuami', 'Suami');
    final clientPhone = Phone('hpistri', 'Istri');

    await hostPhone.finance.saveTransaction(
      type: 'expense',
      amountIdr: 45000,
      category: 'BBM Kendaraan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 9, 8),
    );
    await clientPhone.finance.saveTransaction(
      type: 'expense',
      amountIdr: 95000,
      category: 'Belanja Dapur & Makan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 9, 9),
    );

    var hostCallbackFired = false;
    final hostSvc = LanSyncService(
      engine: hostPhone.engine,
      profile: () => hostPhone.profile,
      afterMerge: () async {},
      onHostSynced: (name, role, merged) {
        hostCallbackFired = merged.inserted == 1;
      },
    );
    final clientSvc = LanSyncService(
      engine: clientPhone.engine,
      profile: () => clientPhone.profile,
      afterMerge: () async {},
    );

    await hostSvc.startHosting(port: 0);
    try {
      final report = await clientSvc.syncWithAny(
        ips: ['127.0.0.1'],
        port: hostSvc.boundPort!,
        code: hostPhone.profile.pairingCode,
      );
      expect(report.merged.inserted, 1);
      expect(hostCallbackFired, true);

      final hostTxs = await hostPhone.db.select(hostPhone.db.transactions).get();
      final clientTxs = await clientPhone.db.select(clientPhone.db.transactions).get();
      expect(hostTxs.length, 2);
      expect(clientTxs.length, 2);
    } finally {
      await hostSvc.stopHosting();
    }
  });

  test('ExternalImportService parses AI markdown JSON, is idempotent, and syncs', () async {
    final a = Phone('hpsuami', 'Suami');
    final b = Phone('hpistri', 'Istri');
    final importer = ExternalImportService(
      db: a.db,
      hlc: a.hlc,
      mergeEngine: a.engine,
    );

    final prompt = ExternalImportService.buildAiConversionPrompt(ImportScope.all);
    expect(prompt.contains('rumah_kita_import'), true);

    const aiReply = '''
Berikut hasil konversi data Anda:
```json
{
  "format": "rumah_kita_import",
  "version": 1,
  "transactions": [
    {"type": "expense", "amountIdr": 65000, "category": "Belanja Dapur & Makan", "walletName": "OVO", "date": "2026-12-05T12:00:00", "note": "Makan siang"}
  ],
  "assets": [
    {"name": "Microwave", "category": "Elektronik", "roomLocation": "Dapur", "purchaseDate": "2025-01-10", "purchasePriceIdr": 1200000, "expectedQty": 1, "condition": "baik"}
  ]
}
```
''';

    final preview = await importer.parseAndPreview(
      rawInput: aiReply,
      profile: a.profile,
    );
    expect(preview.transactions.length, 1);
    expect(preview.newWalletNames, ['OVO']);
    expect(preview.assets.length, 1);

    final m1 = await importer.commitImport(preview: preview, profile: a.profile);
    expect(m1.inserted, 3); // 1 new wallet + 1 tx + 1 asset

    // Re-importing the exact same JSON must not duplicate rows
    final preview2 = await importer.parseAndPreview(
      rawInput: aiReply,
      profile: a.profile,
    );
    await importer.commitImport(preview: preview2, profile: a.profile);
    expect((await a.db.select(a.db.transactions).get()).length, 1);

    // Sync imported data to Wife's phone
    await b.engine.applyPayload(await a.export());
    expect((await b.db.select(b.db.transactions).get()).length, 1);
    expect((await b.db.select(b.db.assets).get()).length, 1);
  });

  test('Gabungan/Suami/Istri tabs separate records & role reassignment syncs', () async {
    final suami = Phone('hpsuami', 'Suami');
    // Simulate wife phone initially defaulting to 'Suami' before switching to 'Istri'
    final istri = Phone('hpistri', 'Suami');

    await suami.finance.saveTransaction(
      type: 'expense',
      amountIdr: 50000,
      category: 'BBM Kendaraan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 10, 8),
    );
    await istri.finance.saveTransaction(
      type: 'expense',
      amountIdr: 120000,
      category: 'Belanja Dapur & Makan',
      walletId: 'wallet-default-tunai',
      transactionDate: DateTime(2026, 12, 10, 9),
    );

    // Wife switches her device profile to Istri and reassigns her device's records
    await istri.finance.reassignDeviceRecordsToRole(
      deviceId: istri.profile.deviceId,
      newRole: 'Istri',
    );

    // 2-way sync
    await suami.engine.applyPayload(await istri.export());
    await istri.engine.applyPayload(await suami.export());

    final gabungan = await suami.finance
        .watchTransactionsForMonth(year: 2026, month: 12, roleOrAuthorFilter: 'Semua')
        .first;
    final onlySuami = await suami.finance
        .watchTransactionsForMonth(year: 2026, month: 12, roleOrAuthorFilter: 'Suami')
        .first;
    final onlyIstri = await suami.finance
        .watchTransactionsForMonth(year: 2026, month: 12, roleOrAuthorFilter: 'Istri')
        .first;

    expect(gabungan.length, 2);
    expect(onlySuami.length, 1);
    expect(onlySuami.first.amountIdr, 50000);
    expect(onlyIstri.length, 1);
    expect(onlyIstri.first.amountIdr, 120000);

    // Editing wife's transaction on husband's phone preserves 'Istri' ownership
    final istriTx = onlyIstri.first;
    await suami.finance.saveTransaction(
      id: istriTx.id,
      type: istriTx.type,
      amountIdr: 125000,
      category: istriTx.category,
      walletId: istriTx.walletId,
      transactionDate: DateTime.fromMillisecondsSinceEpoch(istriTx.transactionDate),
      note: 'Koreksi nominal',
    );
    final updatedIstri = await suami.finance
        .watchTransactionsForMonth(year: 2026, month: 12, roleOrAuthorFilter: 'Istri')
        .first;
    expect(updatedIstri.length, 1);
    expect(updatedIstri.first.amountIdr, 125000);
    expect(updatedIstri.first.authorName, 'Istri');
  });
}
