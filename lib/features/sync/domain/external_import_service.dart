import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../../core/profile/device_profile.dart';
import '../../../core/sync/hlc_clock.dart';
import '../../../database/app_database.dart';
import '../../assets/data/asset_repository.dart';
import '../../finance/data/finance_repository.dart';
import 'chronological_merge_engine.dart';

enum ImportScope { all, finance, assets, vehicles }

class ImportPreviewResult {
  final List<Map<String, Object?>> wallets;
  final List<Map<String, Object?>> transactions;
  final List<Map<String, Object?>> assets;
  final List<Map<String, Object?>> vehicles;
  final List<Map<String, Object?>> vehicleLogs;
  final List<String> newWalletNames;
  final List<String> warnings;

  const ImportPreviewResult({
    required this.wallets,
    required this.transactions,
    required this.assets,
    required this.vehicles,
    required this.vehicleLogs,
    required this.newWalletNames,
    required this.warnings,
  });

  int get totalItems =>
      wallets.length +
      transactions.length +
      assets.length +
      vehicles.length +
      vehicleLogs.length;

  Map<String, dynamic> toMergePayload({
    required String deviceId,
    required String name,
    required String role,
  }) {
    return {
      'app': 'rumah_kita',
      'version': 1,
      'deviceId': deviceId,
      'name': name,
      'role': role,
      'exportedAt': DateTime.now().millisecondsSinceEpoch,
      'tables': {
        'wallets': wallets,
        'transactions': transactions,
        'assets': assets,
        'stock_opname_sessions': <Map<String, Object?>>[],
        'stock_opname_items': <Map<String, Object?>>[],
        'vehicles': vehicles,
        'vehicle_logs': vehicleLogs,
        'vehicle_trips': <Map<String, Object?>>[],
        'installment_plans': <Map<String, Object?>>[],
        'installment_payments': <Map<String, Object?>>[],
      },
    };
  }
}

class ExternalImportService {
  final AppDatabase db;
  final HlcClock hlc;
  final ChronologicalMergeEngine mergeEngine;

  ExternalImportService({
    required this.db,
    required this.hlc,
    required this.mergeEngine,
  });

  /// Builds a ready-to-paste AI prompt that converts any external app export
  /// (CSV/Excel/JSON/text) into the clean `rumah_kita_import` v1 JSON schema.
  static String buildAiConversionPrompt(ImportScope scope) {
    final buf = StringBuffer()
      ..writeln(
        'Konversikan data ekspor aplikasi berikut menjadi JSON valid untuk aplikasi RumahKita (format "rumah_kita_import" v1).',
      )
      ..writeln()
      ..writeln('ATURAN WAJIB:')
      ..writeln(
        '1. Keluarkan HANYA 1 blok JSON valid (tanpa penjelasan tambahan).',
      )
      ..writeln(
        '2. Semua nominal uang dalam integer Rupiah tanpa titik/koma (contoh: 150000).',
      )
      ..writeln(
        '3. Semua tanggal gunakan format ISO-8601 "YYYY-MM-DD" atau "YYYY-MM-DDTHH:mm:ss".',
      )
      ..writeln(
        '4. Untuk nama dompet, pakai nama jelas (mis. "Tunai Rumah", "Rekening Suami", "Rekening Istri", "BCA", "SPayLater").',
      )
      ..writeln()
      ..writeln('SKEMA JSON TARGET:')
      ..writeln('```json')
      ..writeln('{')
      ..writeln('  "format": "rumah_kita_import",')
      ..writeln('  "version": 1,');

    if (scope == ImportScope.all || scope == ImportScope.finance) {
      buf
        ..writeln('  "wallets": [')
        ..writeln(
          '    {"name": "BCA", "walletType": "bank", "initialBalanceIdr": 0, "creditLimitIdr": 0}',
        )
        ..writeln('  ],')
        ..writeln('  "transactions": [')
        ..writeln(
          '    {"type": "expense", "amountIdr": 50000, "category": "Belanja Dapur & Makan", "walletName": "Tunai Rumah", "date": "2026-12-01T08:30:00", "note": "Sayur"}',
        )
        ..writeln('  ],');
    }

    if (scope == ImportScope.all || scope == ImportScope.assets) {
      buf
        ..writeln('  "assets": [')
        ..writeln(
          '    {"name": "Kulkas 2 Pintu", "category": "Elektronik", "roomLocation": "Dapur", "purchaseDate": "2024-05-10", "purchasePriceIdr": 4500000, "expectedQty": 1, "condition": "baik", "note": ""}',
        )
        ..writeln('  ],');
    }

    if (scope == ImportScope.all || scope == ImportScope.vehicles) {
      buf
        ..writeln('  "vehicles": [')
        ..writeln(
          '    {"name": "Vario Harian", "vehicleType": "bike", "plateNumber": "B 1234 XYZ", "brandModel": "Honda Vario 160", "year": 2023, "currentOdometerKm": 12500}',
        )
        ..writeln('  ],')
        ..writeln('  "vehicle_logs": [')
        ..writeln(
          '    {"vehicleName": "Vario Harian", "logType": "fuel", "componentPoint": "fuel", "date": "2026-12-01", "odometerKm": 12500, "fuelLitres": 4.2, "totalCostIdr": 42000, "walletName": "Tunai Rumah", "note": "Pertamax"}',
        )
        ..writeln('  ],');
    }

    buf
      ..writeln('  "sourceApp": "nama_aplikasi_asal"')
      ..writeln('}')
      ..writeln('```')
      ..writeln()
      ..writeln('NILAI ENUM VALID:')
      ..writeln(
        '- walletType: cash | bank | savings | credit_card | paylater',
      )
      ..writeln(
        '- transaction.type: income | expense',
      )
      ..writeln(
        '- Kategori Pemasukan: ${FinanceRepository.incomeCategories.join(', ')}',
      )
      ..writeln(
        '- Kategori Pengeluaran: ${FinanceRepository.expenseCategories.join(', ')}',
      )
      ..writeln(
        '- Kategori Aset: ${AssetRepository.categories.join(', ')}',
      )
      ..writeln(
        '- Ruangan Aset: ${AssetRepository.rooms.join(', ')}',
      )
      ..writeln(
        '- Kondisi Aset: baik | perlu_perbaikan | rusak | hilang',
      )
      ..writeln(
        '- vehicleType: bike | car; logType: fuel | maintenance | tax',
      )
      ..writeln(
        '- componentPoint: front_tire | rear_tire | engine | oil | brake_battery | other | fuel | annual_tax | five_year_tax',
      )
      ..writeln()
      ..writeln('TEMPEL DATA EKSPOR SAYA DI BAWAH INI:')
      ..writeln('---');

    return buf.toString();
  }

  static String _extractJson(String raw) {
    final trimmed = raw.trim();
    final fenceMatch = RegExp(
      r'```(?:json)?\s*([\s\S]*?)\s*```',
    ).firstMatch(trimmed);
    if (fenceMatch != null) {
      return fenceMatch.group(1)!.trim();
    }
    final firstBrace = trimmed.indexOf('{');
    final lastBrace = trimmed.lastIndexOf('}');
    if (firstBrace >= 0 && lastBrace > firstBrace) {
      return trimmed.substring(firstBrace, lastBrace + 1);
    }
    return trimmed;
  }

  static int _parseDateMs(Object? raw, int fallbackMs) {
    if (raw == null) return fallbackMs;
    if (raw is int) return raw > 100000000000 ? raw : raw * 1000;
    if (raw is num) return raw.toInt();
    final s = raw.toString().trim();
    if (s.isEmpty) return fallbackMs;
    final parsed = DateTime.tryParse(s);
    return parsed?.millisecondsSinceEpoch ?? fallbackMs;
  }

  static int _parseInt(Object? raw, [int fallback = 0]) {
    if (raw == null) return fallback;
    if (raw is int) return raw;
    if (raw is num) return raw.round();
    final digits = raw.toString().replaceAll(RegExp(r'[^0-9-]'), '');
    return int.tryParse(digits) ?? fallback;
  }

  static double? _parseDouble(Object? raw) {
    if (raw == null) return null;
    if (raw is num) return raw.toDouble();
    return double.tryParse(raw.toString().trim().replaceAll(',', '.'));
  }

  static String _deterministicId(String prefix, String key) {
    final digest = sha1.convert(utf8.encode(key)).toString().substring(0, 16);
    return 'imp-$prefix-$digest';
  }

  Future<ImportPreviewResult> parseAndPreview({
    required String rawInput,
    required DeviceProfile profile,
  }) async {
    final cleaned = _extractJson(rawInput);
    final decoded = jsonDecode(cleaned);
    if (decoded is! Map) {
      throw const FormatException('Format JSON tidak valid (harus berupa objek).');
    }
    final root = decoded.cast<String, dynamic>();
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final warnings = <String>[];

    // Load existing wallets & vehicles for smart name matching
    final existingWallets = await db.select(db.wallets).get();
    final walletByLowerName = <String, String>{
      for (final w in existingWallets.where((x) => !x.isDeleted))
        w.name.trim().toLowerCase(): w.id,
    };
    walletByLowerName.putIfAbsent('tunai', () => 'wallet-default-tunai');
    walletByLowerName.putIfAbsent('cash', () => 'wallet-default-tunai');

    final existingVehicles = await db.select(db.vehicles).get();
    final vehicleByLowerName = <String, String>{
      for (final v in existingVehicles.where((x) => !x.isDeleted))
        v.name.trim().toLowerCase(): v.id,
    };

    final outWallets = <Map<String, Object?>>[];
    final newWalletNames = <String>[];

    String ensureWalletId(
      String? rawName, {
      String walletType = 'cash',
      int initialBalance = 0,
      int creditLimit = 0,
    }) {
      final name = (rawName ?? '').trim();
      if (name.isEmpty) return 'wallet-default-tunai';
      final key = name.toLowerCase();
      final existing = walletByLowerName[key];
      if (existing != null) return existing;

      final id = _deterministicId('wal', key);
      walletByLowerName[key] = id;
      newWalletNames.add(name);
      outWallets.add({
        'id': id,
        'name': name,
        'wallet_type': walletType,
        'initial_balance_idr': initialBalance,
        'color_hex': '#0F766E',
        'credit_limit_idr': creditLimit,
        'statement_day': null,
        'due_day': null,
        'created_at': nowMs,
        'updated_at': nowMs,
        'hlc': hlc.now(),
        'author_id': profile.deviceId,
        'author_name': profile.displayName,
        'is_deleted': 0,
      });
      return id;
    }

    // 1. Wallets
    for (final raw in (root['wallets'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final name = (raw['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      ensureWalletId(
        name,
        walletType: (raw['walletType'] ?? 'bank').toString(),
        initialBalance: _parseInt(raw['initialBalanceIdr']),
        creditLimit: _parseInt(raw['creditLimitIdr']),
      );
    }

    // 2. Transactions
    final outTxs = <Map<String, Object?>>[];
    final rawTxs = (root['transactions'] as List?) ?? const [];
    for (var i = 0; i < rawTxs.length; i++) {
      final raw = rawTxs[i];
      if (raw is! Map) {
        warnings.add('Transaksi #${i + 1} bukan objek valid, dilewati.');
        continue;
      }
      final amount = _parseInt(raw['amountIdr'] ?? raw['amount']);
      if (amount <= 0) {
        warnings.add('Transaksi #${i + 1} nominal <= 0, dilewati.');
        continue;
      }
      final typeRaw = (raw['type'] ?? 'expense').toString().toLowerCase();
      final type = typeRaw == 'income' ? 'income' : 'expense';
      final category = (raw['category'] ?? 'Lainnya').toString().trim();
      final walletId = ensureWalletId(
        (raw['walletName'] ?? raw['wallet'])?.toString(),
      );
      final txDate = _parseDateMs(raw['date'] ?? raw['transactionDate'], nowMs);
      final note = (raw['note'] ?? '').toString().trim();
      final id = _deterministicId(
        'tx',
        '$type|$amount|$category|$walletId|$txDate|$note',
      );
      outTxs.add({
        'id': id,
        'type': type,
        'amount_idr': amount,
        'category': category.isEmpty ? 'Lainnya' : category,
        'wallet_id': walletId,
        'transaction_date': txDate,
        'note': note,
        'linked_source_type': null,
        'linked_source_id': null,
        'created_at': txDate,
        'updated_at': nowMs,
        'hlc': hlc.now(),
        'author_id': profile.deviceId,
        'author_name': profile.displayName,
        'is_deleted': 0,
      });
    }

    // 3. Assets
    final outAssets = <Map<String, Object?>>[];
    for (final raw in (root['assets'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final name = (raw['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      final room = (raw['roomLocation'] ?? 'Lainnya').toString().trim();
      final cat = (raw['category'] ?? 'Lainnya').toString().trim();
      final qty = _parseInt(raw['expectedQty'], 1);
      final pDate = _parseDateMs(raw['purchaseDate'], nowMs);
      final price = _parseInt(raw['purchasePriceIdr']);
      final cond = (raw['condition'] ?? 'baik').toString();
      final note = (raw['note'] ?? '').toString().trim();
      final id = _deterministicId('ast', '$name|$room|$cat|$pDate');
      outAssets.add({
        'id': id,
        'name': name,
        'category': cat.isEmpty ? 'Lainnya' : cat,
        'room_location': room.isEmpty ? 'Lainnya' : room,
        'purchase_date': pDate,
        'purchase_price_idr': price,
        'expected_qty': qty <= 0 ? 1 : qty,
        'last_actual_qty': qty <= 0 ? 1 : qty,
        'condition': cond,
        'last_opname_at': null,
        'note': note,
        'created_at': nowMs,
        'updated_at': nowMs,
        'hlc': hlc.now(),
        'author_id': profile.deviceId,
        'author_name': profile.displayName,
        'is_deleted': 0,
      });
    }

    // 4. Vehicles
    final outVehicles = <Map<String, Object?>>[];
    String ensureVehicleId(String rawName, {Map? meta}) {
      final name = rawName.trim().isEmpty ? 'Kendaraan Impor' : rawName.trim();
      final key = name.toLowerCase();
      final existing = vehicleByLowerName[key];
      if (existing != null) return existing;

      final id = _deterministicId('veh', key);
      vehicleByLowerName[key] = id;
      outVehicles.add({
        'id': id,
        'name': name,
        'vehicle_type': (meta?['vehicleType'] ?? 'bike').toString() == 'car'
            ? 'car'
            : 'bike',
        'plate_number': (meta?['plateNumber'] ?? '-')
            .toString()
            .toUpperCase(),
        'brand_model': (meta?['brandModel'] ?? '').toString(),
        'year': _parseInt(meta?['year'], DateTime.now().year),
        'current_odometer_km': _parseInt(meta?['currentOdometerKm']),
        'annual_tax_due_date': meta?['annualTaxDueDate'] != null
            ? _parseDateMs(meta!['annualTaxDueDate'], nowMs)
            : null,
        'five_year_tax_due_date': null,
        'estimated_tax_idr': _parseInt(meta?['estimatedTaxIdr']),
        'note': (meta?['note'] ?? '').toString(),
        'created_at': nowMs,
        'updated_at': nowMs,
        'hlc': hlc.now(),
        'author_id': profile.deviceId,
        'author_name': profile.displayName,
        'is_deleted': 0,
      });
      return id;
    }

    for (final raw in (root['vehicles'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final name = (raw['name'] ?? '').toString().trim();
      if (name.isEmpty) continue;
      ensureVehicleId(name, meta: raw);
    }

    // 5. Vehicle Logs
    final outLogs = <Map<String, Object?>>[];
    for (final raw in (root['vehicle_logs'] as List?) ?? const []) {
      if (raw is! Map) continue;
      final vId = ensureVehicleId((raw['vehicleName'] ?? '').toString());
      final logType = (raw['logType'] ?? 'maintenance').toString();
      final point = (raw['componentPoint'] ??
              (logType == 'fuel' ? 'fuel' : 'other'))
          .toString();
      final sDate = _parseDateMs(raw['date'] ?? raw['serviceDate'], nowMs);
      final odo = _parseInt(raw['odometerKm']);
      final cost = _parseInt(raw['totalCostIdr']);
      final litres = _parseDouble(raw['fuelLitres']);
      final walletId = ensureWalletId(raw['walletName']?.toString());
      final note = (raw['note'] ?? '').toString().trim();
      final id = _deterministicId(
        'vlog',
        '$vId|$logType|$point|$sDate|$odo|$cost',
      );
      outLogs.add({
        'id': id,
        'vehicle_id': vId,
        'log_type': logType,
        'component_point': point,
        'custom_category_label': raw['customCategoryLabel']?.toString(),
        'service_date': sDate,
        'odometer_km': odo,
        'fuel_litres': litres,
        'price_per_litre_idr': null,
        'is_full_tank': 1,
        'calculated_km_per_litre': null,
        'total_cost_idr': cost,
        'wallet_id': walletId,
        'next_due_date': raw['nextDueDate'] != null
            ? _parseDateMs(raw['nextDueDate'], nowMs)
            : null,
        'next_due_odometer_km': raw['nextDueOdometerKm'] != null
            ? _parseInt(raw['nextDueOdometerKm'])
            : null,
        'next_due_engine_hours': _parseDouble(raw['nextDueEngineHours']),
        'oil_top_up_litres': _parseDouble(raw['oilTopUpLitres']),
        'oil_level_status': raw['oilLevelStatus']?.toString(),
        'is_schedule_resolved': 0,
        'note': note,
        'created_at': sDate,
        'updated_at': nowMs,
        'hlc': hlc.now(),
        'author_id': profile.deviceId,
        'author_name': profile.displayName,
        'is_deleted': 0,
      });
    }

    return ImportPreviewResult(
      wallets: outWallets,
      transactions: outTxs,
      assets: outAssets,
      vehicles: outVehicles,
      vehicleLogs: outLogs,
      newWalletNames: newWalletNames,
      warnings: warnings,
    );
  }

  Future<MergeResult> commitImport({
    required ImportPreviewResult preview,
    required DeviceProfile profile,
  }) async {
    final payload = preview.toMergePayload(
      deviceId: profile.deviceId,
      name: profile.displayName,
      role: profile.role,
    );
    return mergeEngine.applyPayload(payload);
  }
}
