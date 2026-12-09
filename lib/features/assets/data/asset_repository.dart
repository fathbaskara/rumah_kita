import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/profile/device_profile.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sync/hlc_clock.dart';
import '../../../database/app_database.dart';

class OpnameItemWithAsset {
  final StockOpnameItem item;
  final Asset asset;

  const OpnameItemWithAsset({required this.item, required this.asset});

  int get variance => item.actualQty - item.expectedQty;
}

class OpnameSessionSummary {
  final StockOpnameSession session;
  final int totalItems;
  final int checkedItems;
  final int discrepancyCount;

  const OpnameSessionSummary({
    required this.session,
    required this.totalItems,
    required this.checkedItems,
    required this.discrepancyCount,
  });
}

class AssetRepository {
  static const List<String> categories = [
    'Elektronik',
    'Perabot & Furnitur',
    'Peralatan Dapur',
    'Dokumen & Logam Mulia',
    'Perkakas & Rumah',
    'Olahraga & Hobi',
    'Lainnya',
  ];

  static const List<String> rooms = [
    'Ruang Tamu',
    'Kamar Utama',
    'Kamar Anak',
    'Dapur',
    'Kamar Mandi',
    'Garasi',
    'Gudang',
    'Lainnya',
  ];

  static const Map<String, String> conditionLabels = {
    'baik': 'Baik',
    'perlu_perbaikan': 'Perlu Perbaikan',
    'rusak': 'Rusak',
    'hilang': 'Hilang',
  };

  final AppDatabase _db;
  final HlcClock _hlc;
  final DeviceProfile Function() _readProfile;
  final Uuid _uuid = const Uuid();

  AssetRepository({
    required AppDatabase db,
    required HlcClock hlc,
    required DeviceProfile Function() readProfile,
  }) : _db = db,
       _hlc = hlc,
       _readProfile = readProfile;

  Stream<List<Asset>> watchActiveAssets({String? roomFilter}) {
    final query = _db.select(_db.assets)
      ..where((a) {
        if (roomFilter != null &&
            roomFilter.isNotEmpty &&
            roomFilter != 'Semua') {
          return a.isDeleted.equals(false) & a.roomLocation.equals(roomFilter);
        }
        return a.isDeleted.equals(false);
      })
      ..orderBy([
        (a) => OrderingTerm.asc(a.roomLocation),
        (a) => OrderingTerm.asc(a.name),
      ]);
    return query.watch();
  }

  Future<String> saveAsset({
    String? id,
    required String name,
    required String category,
    required String roomLocation,
    required DateTime purchaseDate,
    required int purchasePriceIdr,
    required int expectedQty,
    int? lastActualQty,
    String condition = 'baik',
    String note = '',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();
    final assetId = id ?? _uuid.v4();

    final existing = await (_db.select(
      _db.assets,
    )..where((a) => a.id.equals(assetId))).getSingleOrNull();

    if (existing != null) {
      await (_db.update(_db.assets)..where((a) => a.id.equals(assetId))).write(
        AssetsCompanion(
          name: Value(name.trim()),
          category: Value(category),
          roomLocation: Value(roomLocation),
          purchaseDate: Value(purchaseDate.millisecondsSinceEpoch),
          purchasePriceIdr: Value(purchasePriceIdr),
          expectedQty: Value(expectedQty),
          lastActualQty: Value(lastActualQty ?? existing.lastActualQty),
          condition: Value(condition),
          note: Value(note.trim()),
          updatedAt: Value(nowMs),
          hlc: Value(hlc),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
          isDeleted: const Value(false),
        ),
      );
      return assetId;
    }

    await _db
        .into(_db.assets)
        .insert(
          AssetsCompanion.insert(
            id: assetId,
            name: name.trim(),
            category: category,
            roomLocation: roomLocation,
            purchaseDate: purchaseDate.millisecondsSinceEpoch,
            purchasePriceIdr: Value(purchasePriceIdr),
            expectedQty: Value(expectedQty),
            lastActualQty: Value(lastActualQty ?? expectedQty),
            condition: Value(condition),
            note: Value(note.trim()),
            createdAt: nowMs,
            updatedAt: nowMs,
            hlc: hlc,
            authorId: profile.deviceId,
            authorName: profile.displayName,
          ),
        );
    return assetId;
  }

  Future<void> softDeleteAsset(String assetId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();

    await (_db.update(_db.assets)..where((a) => a.id.equals(assetId))).write(
      AssetsCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(nowMs),
        hlc: Value(hlc),
        authorId: Value(profile.deviceId),
        authorName: Value(profile.displayName),
      ),
    );
  }

  Future<String> createStockOpnameSession({
    required String title,
    String? roomFilter,
    String note = '',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    final sessionId = _uuid.v4();
    final normalizedRoom =
        (roomFilter == null || roomFilter == 'Semua' || roomFilter.isEmpty)
        ? null
        : roomFilter;

    await _db.transaction(() async {
      await _db
          .into(_db.stockOpnameSessions)
          .insert(
            StockOpnameSessionsCompanion.insert(
              id: sessionId,
              title: title.trim(),
              sessionDate: nowMs,
              roomFilter: Value(normalizedRoom),
              status: const Value('draft'),
              note: Value(note.trim()),
              createdAt: nowMs,
              updatedAt: nowMs,
              hlc: _hlc.now(),
              authorId: profile.deviceId,
              authorName: profile.displayName,
            ),
          );

      final assetQuery = _db.select(_db.assets)
        ..where((a) {
          if (normalizedRoom != null) {
            return a.isDeleted.equals(false) &
                a.roomLocation.equals(normalizedRoom);
          }
          return a.isDeleted.equals(false);
        });
      final targetAssets = await assetQuery.get();

      for (final asset in targetAssets) {
        await _db
            .into(_db.stockOpnameItems)
            .insert(
              StockOpnameItemsCompanion.insert(
                id: _uuid.v4(),
                sessionId: sessionId,
                assetId: asset.id,
                expectedQty: asset.expectedQty,
                actualQty: asset.lastActualQty,
                condition: Value(asset.condition),
                isChecked: const Value(false),
                checkedAt: nowMs,
                note: const Value(''),
                createdAt: nowMs,
                updatedAt: nowMs,
                hlc: _hlc.now(),
                authorId: profile.deviceId,
                authorName: profile.displayName,
              ),
            );
      }
    });

    return sessionId;
  }

  Stream<List<OpnameSessionSummary>> watchOpnameSessions() {
    return _db
        .customSelect(
          '''
      SELECT s.*,
        (SELECT COUNT(*) FROM stock_opname_items i WHERE i.session_id = s.id AND i.is_deleted = 0) AS total_items,
        (SELECT COUNT(*) FROM stock_opname_items i WHERE i.session_id = s.id AND i.is_deleted = 0 AND i.is_checked = 1) AS checked_items,
        (SELECT COUNT(*) FROM stock_opname_items i WHERE i.session_id = s.id AND i.is_deleted = 0 AND i.is_checked = 1 AND (i.actual_qty != i.expected_qty OR i.condition != 'baik')) AS discrepancy_count
      FROM stock_opname_sessions s
      WHERE s.is_deleted = 0
      ORDER BY s.session_date DESC
      ''',
          readsFrom: {_db.stockOpnameSessions, _db.stockOpnameItems},
        )
        .watch()
        .map((rows) {
          return rows.map((r) {
            return OpnameSessionSummary(
              session: _db.stockOpnameSessions.map(r.data),
              totalItems: r.read<int>('total_items'),
              checkedItems: r.read<int>('checked_items'),
              discrepancyCount: r.read<int>('discrepancy_count'),
            );
          }).toList();
        });
  }

  Stream<List<OpnameItemWithAsset>> watchSessionItems(String sessionId) {
    final query =
        _db.select(_db.stockOpnameItems).join([
            innerJoin(
              _db.assets,
              _db.assets.id.equalsExp(_db.stockOpnameItems.assetId),
            ),
          ])
          ..where(
            _db.stockOpnameItems.sessionId.equals(sessionId) &
                _db.stockOpnameItems.isDeleted.equals(false),
          )
          ..orderBy([
            OrderingTerm.asc(_db.assets.roomLocation),
            OrderingTerm.asc(_db.assets.name),
          ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return OpnameItemWithAsset(
          item: row.readTable(_db.stockOpnameItems),
          asset: row.readTable(_db.assets),
        );
      }).toList();
    });
  }

  Future<void> updateOpnameItem({
    required String itemId,
    required int actualQty,
    required String condition,
    required bool isChecked,
    String? note,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();

    await _db.transaction(() async {
      final current = await (_db.select(
        _db.stockOpnameItems,
      )..where((i) => i.id.equals(itemId))).getSingleOrNull();
      if (current == null) return;

      await (_db.update(
        _db.stockOpnameItems,
      )..where((i) => i.id.equals(itemId))).write(
        StockOpnameItemsCompanion(
          actualQty: Value(actualQty < 0 ? 0 : actualQty),
          condition: Value(condition),
          isChecked: Value(isChecked),
          checkedAt: Value(nowMs),
          note: note != null ? Value(note.trim()) : const Value.absent(),
          updatedAt: Value(nowMs),
          hlc: Value(_hlc.now()),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
        ),
      );

      if (isChecked) {
        await (_db.update(
          _db.assets,
        )..where((a) => a.id.equals(current.assetId))).write(
          AssetsCompanion(
            lastActualQty: Value(actualQty < 0 ? 0 : actualQty),
            condition: Value(condition),
            lastOpnameAt: Value(nowMs),
            updatedAt: Value(nowMs),
            hlc: Value(_hlc.now()),
            authorId: Value(profile.deviceId),
            authorName: Value(profile.displayName),
          ),
        );
      }
    });
  }

  Future<void> completeSession(String sessionId) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    await (_db.update(
      _db.stockOpnameSessions,
    )..where((s) => s.id.equals(sessionId))).write(
      StockOpnameSessionsCompanion(
        status: const Value('completed'),
        updatedAt: Value(nowMs),
        hlc: Value(_hlc.now()),
        authorId: Value(profile.deviceId),
        authorName: Value(profile.displayName),
      ),
    );
  }

  /// Recomputes each asset's `lastActualQty`, `condition`, and `lastOpnameAt`
  /// from the chronologically newest checked StockOpnameItem after a P2P sync.
  Future<void> reconcileAssetsAfterSync() async {
    final allAssets = await (_db.select(
      _db.assets,
    )..where((a) => a.isDeleted.equals(false))).get();

    for (final asset in allAssets) {
      final latestChecked =
          await (_db.select(_db.stockOpnameItems)
                ..where(
                  (i) =>
                      i.assetId.equals(asset.id) &
                      i.isDeleted.equals(false) &
                      i.isChecked.equals(true),
                )
                ..orderBy([
                  (i) => OrderingTerm.desc(i.checkedAt),
                  (i) => OrderingTerm.desc(i.hlc),
                ])
                ..limit(1))
              .getSingleOrNull();

      if (latestChecked != null &&
          (asset.lastOpnameAt == null ||
              latestChecked.checkedAt >= asset.lastOpnameAt!)) {
        await (_db.update(
          _db.assets,
        )..where((a) => a.id.equals(asset.id))).write(
          AssetsCompanion(
            lastActualQty: Value(latestChecked.actualQty),
            condition: Value(latestChecked.condition),
            lastOpnameAt: Value(latestChecked.checkedAt),
          ),
        );
      }
    }
  }
}

final assetRepositoryProvider = Provider<AssetRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final hlc = ref.watch(hlcClockProvider);
  return AssetRepository(
    db: db,
    hlc: hlc,
    readProfile: () => ref.read(deviceProfileProvider),
  );
});
