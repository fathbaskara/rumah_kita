import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/sync/hlc_clock.dart';
import '../../../database/app_database.dart';
import '../../assets/data/asset_repository.dart';

class MergeResult {
  final Map<String, int> insertedByTable;
  final Map<String, int> updatedByTable;

  MergeResult(this.insertedByTable, this.updatedByTable);

  int get inserted => insertedByTable.values.fold(0, (a, b) => a + b);
  int get updated => updatedByTable.values.fold(0, (a, b) => a + b);

  String summary() {
    if (inserted == 0 && updated == 0) return 'Sudah sama, tidak ada perubahan.';
    final parts = <String>[];
    insertedByTable.forEach((k, v) {
      if (v > 0) parts.add('+$v ${_label(k)}');
    });
    updatedByTable.forEach((k, v) {
      if (v > 0) parts.add('~$v ${_label(k)} diperbarui');
    });
    return parts.join(', ');
  }

  static String _label(String t) => switch (t) {
    'wallets' => 'dompet',
    'transactions' => 'transaksi',
    'assets' => 'aset',
    'stock_opname_sessions' => 'sesi opname',
    'stock_opname_items' => 'item opname',
    'vehicles' => 'kendaraan',
    'vehicle_logs' => 'catatan kendaraan',
    'vehicle_trips' => 'perjalanan kendaraan',
    'installment_plans' => 'rencana cicilan',
    'installment_payments' => 'pembayaran cicilan',
    _ => t,
  };
}

/// Chronological merge of two offline databases. Rows have UUID ids, so
/// independent records from both phones are all kept; for edits of the same
/// row the newer HLC wins (soft-deleted tombstones propagate too).
class ChronologicalMergeEngine {
  static const List<String> syncTables = [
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

  final AppDatabase db;
  final HlcClock hlc;

  ChronologicalMergeEngine(this.db, this.hlc);

  Future<Map<String, dynamic>> exportPayload({
    required String deviceId,
    required String name,
    required String role,
  }) async {
    final tables = <String, List<Map<String, Object?>>>{};
    for (final t in syncTables) {
      final rows = await db.customSelect('SELECT * FROM $t').get();
      tables[t] = rows.map((r) => Map<String, Object?>.from(r.data)).toList();
    }
    return {
      'app': 'rumah_kita',
      'version': 1,
      'deviceId': deviceId,
      'name': name,
      'role': role,
      'exportedAt': DateTime.now().millisecondsSinceEpoch,
      'tables': tables,
    };
  }

  String encode(Map<String, dynamic> payload) => jsonEncode(payload);

  Future<MergeResult> applyPayload(Map<String, dynamic> payload) async {
    if (payload['app'] != 'rumah_kita') {
      throw const FormatException('Bukan data RumahKita.');
    }
    final tables = (payload['tables'] as Map).cast<String, dynamic>();
    final inserted = <String, int>{};
    final updated = <String, int>{};

    await db.transaction(() async {
      for (final t in syncTables) {
        inserted[t] = 0;
        updated[t] = 0;
        final rows = (tables[t] as List?) ?? const [];
        if (rows.isEmpty) continue;

        final infoRows = await db.customSelect('PRAGMA table_info($t)').get();
        final validCols = infoRows
            .map((r) => r.read<String>('name'))
            .toSet();

        for (final raw in rows) {
          final row = (raw as Map).cast<String, Object?>();
          final id = row['id'] as String;
          final incomingHlc = row['hlc'] as String;
          hlc.receive(incomingHlc);

          final local = await db
              .customSelect(
                'SELECT hlc FROM $t WHERE id = ?',
                variables: [Variable.withString(id)],
              )
              .getSingleOrNull();

          final cols = row.keys.where(validCols.contains).toList();
          if (cols.isEmpty) continue;
          final args = cols.map((c) => _variable(row[c])).toList();
          final colList = cols.join(', ');
          final qs = List.filled(cols.length, '?').join(', ');

          if (local == null) {
            await db.customStatement(
              'INSERT INTO $t ($colList) VALUES ($qs)',
              args.map((v) => v.value).toList(),
            );
            inserted[t] = inserted[t]! + 1;
          } else if (incomingHlc.compareTo(local.read<String>('hlc')) > 0) {
            final updateCols = cols.where((c) => c != 'id').toList();
            if (updateCols.isNotEmpty) {
              final setClause = updateCols.map((c) => '$c = ?').join(', ');
              final updateArgs = [
                ...updateCols.map((c) => _variable(row[c]).value),
                id,
              ];
              await db.customStatement(
                'UPDATE $t SET $setClause WHERE id = ?',
                updateArgs,
              );
              updated[t] = updated[t]! + 1;
            }
          }
        }
      }
    });

    db.markTablesUpdated(db.allTables);
    return MergeResult(inserted, updated);
  }

  static Variable _variable(Object? v) {
    if (v == null) return const Variable<Object>(null);
    if (v is int) return Variable<int>(v);
    if (v is double) return Variable<double>(v);
    if (v is bool) return Variable<int>(v ? 1 : 0);
    return Variable<String>(v.toString());
  }

  /// Rebuild derived values (odometer, km/L, asset qty) after a merge.
  Future<void> recomputeDerived({
    required Future<void> Function() recomputeVehicles,
    required AssetRepository assetRepo,
  }) async {
    await recomputeVehicles();
    await assetRepo.reconcileAssetsAfterSync();
  }
}
