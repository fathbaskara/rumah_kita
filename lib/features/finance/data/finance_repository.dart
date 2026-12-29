import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/profile/device_profile.dart';
import '../../../core/providers/app_providers.dart';
import '../../../core/sync/hlc_clock.dart';
import '../../../database/app_database.dart';

class MonthlyFinanceSummary {
  final int totalIncomeIdr;
  final int totalExpenseIdr;
  final Map<String, int> expenseByCategory;
  final int transactionCount;

  const MonthlyFinanceSummary({
    required this.totalIncomeIdr,
    required this.totalExpenseIdr,
    required this.expenseByCategory,
    required this.transactionCount,
  });

  int get netIdr => totalIncomeIdr - totalExpenseIdr;
}

class WalletWithBalance {
  final Wallet wallet;
  final int currentBalanceIdr;

  const WalletWithBalance({
    required this.wallet,
    required this.currentBalanceIdr,
  });

  bool get isCreditAccount =>
      wallet.walletType == 'credit_card' || wallet.walletType == 'paylater';

  int get usedCreditIdr =>
      isCreditAccount && currentBalanceIdr < 0 ? -currentBalanceIdr : 0;

  int get remainingLimitIdr => isCreditAccount
      ? (wallet.creditLimitIdr - usedCreditIdr).clamp(0, 1 << 60)
      : 0;
}

class InstallmentPlanDetail {
  final InstallmentPlan plan;
  final String walletName;
  final List<InstallmentPayment> payments;

  const InstallmentPlanDetail({
    required this.plan,
    required this.walletName,
    required this.payments,
  });

  InstallmentPayment? get nextUnpaid {
    for (final p in payments) {
      if (!p.isPaid) return p;
    }
    return null;
  }

  int get remainingAmountIdr => payments
      .where((p) => !p.isPaid)
      .fold<int>(0, (sum, p) => sum + p.amountIdr);
}

class FinanceRepository {
  static const List<String> incomeCategories = [
    'Gaji Utama',
    'Bonus / THR',
    'Usaha & Sampingan',
    'Investasi / Bagi Hasil',
    'Hadiah / Kiriman',
    'Lainnya',
  ];

  static const List<String> expenseCategories = [
    'Belanja Dapur & Makan',
    'Listrik, Air & Internet',
    'BBM Kendaraan',
    'Servis Kendaraan',
    'Pajak Kendaraan',
    'Rumah & Kebersihan',
    'Anak & Pendidikan',
    'Kesehatan',
    'Keluarga & Sedekah',
    'Rekonsiliasi Saldo',
    'Lainnya',
  ];

  static bool canUseWallet(Wallet wallet, String activeRole) {
    return wallet.ownerRole == 'Bersama' || wallet.ownerRole == activeRole;
  }

  static bool isInternalTransfer(FinanceTransaction tx) {
    return tx.linkedSourceType == 'credit_repayment' ||
        tx.linkedSourceType == 'wallet_transfer_out' ||
        tx.linkedSourceType == 'wallet_transfer_in';
  }

  final AppDatabase _db;
  final HlcClock _hlc;
  final DeviceProfile Function() _readProfile;
  final Uuid _uuid = const Uuid();

  FinanceRepository({
    required AppDatabase db,
    required HlcClock hlc,
    required DeviceProfile Function() readProfile,
  }) : _db = db,
       _hlc = hlc,
       _readProfile = readProfile;

  Stream<List<Wallet>> watchActiveWallets() {
    return (_db.select(_db.wallets)
          ..where((w) => w.isDeleted.equals(false))
          ..orderBy([(w) => OrderingTerm.asc(w.createdAt)]))
        .watch();
  }

  Stream<List<WalletWithBalance>> watchWalletsWithBalances() {
    return _db
        .customSelect(
          '''
      SELECT w.*,
        w.initial_balance_idr + COALESCE((
          SELECT SUM(CASE WHEN t.type = 'income' THEN t.amount_idr ELSE -t.amount_idr END)
          FROM transactions t
          WHERE t.wallet_id = w.id AND t.is_deleted = 0
        ), 0) AS live_balance
      FROM wallets w
      WHERE w.is_deleted = 0
      ORDER BY w.created_at ASC
      ''',
          readsFrom: {_db.wallets, _db.transactions},
        )
        .watch()
        .map((rows) {
          return rows.map((row) {
            final wallet = _db.wallets.map(row.data);
            final liveBalance = row.read<int>('live_balance');
            return WalletWithBalance(
              wallet: wallet,
              currentBalanceIdr: liveBalance,
            );
          }).toList();
        });
  }

  Future<void> saveWallet({
    String? id,
    required String name,
    required String walletType,
    required int initialBalanceIdr,
    String ownerRole = 'Bersama',
    int creditLimitIdr = 0,
    int? statementDay,
    int? dueDay,
    String colorHex = '#0F766E',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();

    if (id != null) {
      final existing = await (_db.select(
        _db.wallets,
      )..where((w) => w.id.equals(id))).getSingleOrNull();
      if (existing != null) {
        await (_db.update(_db.wallets)..where((w) => w.id.equals(id))).write(
          WalletsCompanion(
            name: Value(name.trim()),
            walletType: Value(walletType),
            initialBalanceIdr: Value(initialBalanceIdr),
            ownerRole: Value(ownerRole),
            creditLimitIdr: Value(creditLimitIdr),
            statementDay: Value(statementDay),
            dueDay: Value(dueDay),
            colorHex: Value(colorHex),
            updatedAt: Value(nowMs),
            hlc: Value(hlc),
            authorId: Value(profile.deviceId),
            authorName: Value(profile.displayName),
          ),
        );
        return;
      }
    }

    await _db
        .into(_db.wallets)
        .insert(
          WalletsCompanion.insert(
            id: id ?? _uuid.v4(),
            name: name.trim(),
            walletType: Value(walletType),
            initialBalanceIdr: Value(initialBalanceIdr),
            ownerRole: Value(ownerRole),
            creditLimitIdr: Value(creditLimitIdr),
            statementDay: Value(statementDay),
            dueDay: Value(dueDay),
            colorHex: Value(colorHex),
            createdAt: nowMs,
            updatedAt: nowMs,
            hlc: hlc,
            authorId: profile.deviceId,
            authorName: profile.displayName,
          ),
        );
  }

  Stream<List<FinanceTransaction>> watchTransactionsForMonth({
    required int year,
    required int month,
    String? roleOrAuthorFilter,
  }) {
    final startMs = DateTime(year, month, 1).millisecondsSinceEpoch;
    final endMs = DateTime(year, month + 1, 1).millisecondsSinceEpoch;

    final query = _db.select(_db.transactions)
      ..where(
        (t) =>
            t.isDeleted.equals(false) &
            t.transactionDate.isBiggerOrEqualValue(startMs) &
            t.transactionDate.isSmallerThanValue(endMs),
      )
      ..orderBy([
        (t) => OrderingTerm.desc(t.transactionDate),
        (t) => OrderingTerm.desc(t.createdAt),
      ]);

    return query.watch().map((list) {
      if (roleOrAuthorFilter == null || roleOrAuthorFilter == 'Semua') {
        return list;
      }
      return list
          .where(
            (tx) => tx.authorName.toLowerCase().contains(
              roleOrAuthorFilter.toLowerCase(),
            ),
          )
          .toList();
    });
  }

  Stream<List<FinanceTransaction>> watchWalletMutations(String walletId) {
    return (_db.select(_db.transactions)
          ..where(
            (t) => t.isDeleted.equals(false) & t.walletId.equals(walletId),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.transactionDate),
            (t) => OrderingTerm.asc(t.createdAt),
          ]))
        .watch();
  }

  Stream<MonthlyFinanceSummary> watchMonthlySummary({
    required int year,
    required int month,
    String? roleOrAuthorFilter,
  }) {
    return watchTransactionsForMonth(
      year: year,
      month: month,
      roleOrAuthorFilter: roleOrAuthorFilter,
    ).map((txs) {
      var income = 0;
      var expense = 0;
      final byCat = <String, int>{};

      for (final tx in txs) {
        if (isInternalTransfer(tx)) continue;
        if (tx.type == 'income') {
          income += tx.amountIdr;
        } else {
          expense += tx.amountIdr;
          byCat[tx.category] = (byCat[tx.category] ?? 0) + tx.amountIdr;
        }
      }
      return MonthlyFinanceSummary(
        totalIncomeIdr: income,
        totalExpenseIdr: expense,
        expenseByCategory: byCat,
        transactionCount: txs.length,
      );
    });
  }

  Future<String> saveTransaction({
    String? id,
    required String type, // 'income' | 'expense'
    required int amountIdr,
    required String category,
    required String walletId,
    required DateTime transactionDate,
    String note = '',
    String? linkedSourceType,
    String? linkedSourceId,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();
    final txId = id ?? _uuid.v4();

    final existing = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(txId))).getSingleOrNull();

    if (existing != null) {
      await (_db.update(
        _db.transactions,
      )..where((t) => t.id.equals(txId))).write(
        TransactionsCompanion(
          type: Value(type),
          amountIdr: Value(amountIdr),
          category: Value(category.trim()),
          walletId: Value(walletId),
          transactionDate: Value(transactionDate.millisecondsSinceEpoch),
          note: Value(note.trim()),
          linkedSourceType: Value(linkedSourceType),
          linkedSourceId: Value(linkedSourceId),
          updatedAt: Value(nowMs),
          hlc: Value(hlc),
          isDeleted: const Value(false),
        ),
      );
      return txId;
    }

    await _db
        .into(_db.transactions)
        .insert(
          TransactionsCompanion.insert(
            id: txId,
            type: type,
            amountIdr: amountIdr,
            category: category.trim(),
            walletId: walletId,
            transactionDate: transactionDate.millisecondsSinceEpoch,
            note: Value(note.trim()),
            linkedSourceType: Value(linkedSourceType),
            linkedSourceId: Value(linkedSourceId),
            createdAt: nowMs,
            updatedAt: nowMs,
            hlc: hlc,
            authorId: profile.deviceId,
            authorName: profile.displayName,
          ),
        );
    return txId;
  }

  Future<void> softDeleteTransaction(String id) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final hlc = _hlc.now();
    final profile = _readProfile();

    final existing = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();

    if (existing != null &&
        (existing.linkedSourceType == 'wallet_transfer_out' ||
            existing.linkedSourceType == 'wallet_transfer_in') &&
        existing.linkedSourceId != null) {
      await (_db.update(_db.transactions)..where(
            (t) =>
                t.linkedSourceId.equals(existing.linkedSourceId!) &
                (t.linkedSourceType.equals('wallet_transfer_out') |
                    t.linkedSourceType.equals('wallet_transfer_in')),
          ))
          .write(
            TransactionsCompanion(
              isDeleted: const Value(true),
              updatedAt: Value(nowMs),
              hlc: Value(hlc),
              authorId: Value(profile.deviceId),
              authorName: Value(profile.displayName),
            ),
          );
      return;
    }

    await (_db.update(_db.transactions)..where((t) => t.id.equals(id))).write(
      TransactionsCompanion(
        isDeleted: const Value(true),
        updatedAt: Value(nowMs),
        hlc: Value(hlc),
        authorId: Value(profile.deviceId),
        authorName: Value(profile.displayName),
      ),
    );
  }

  /// Automatically creates, updates, or soft-deletes a linked Spending transaction
  /// whenever a Vehicle Fuel, Maintenance, or Tax log is saved.
  Future<void> syncLinkedVehicleExpense({
    required String vehicleLogId,
    required int amountIdr,
    required String category,
    required String? walletId,
    required DateTime serviceDate,
    required String descriptionNote,
    bool forceDelete = false,
  }) async {
    // Deterministic transaction ID derived from vehicleLogId so even if both
    // phones sync concurrently, the linked expense row never duplicates!
    final deterministicTxId = 'tx-veh-$vehicleLogId';

    final existing = await (_db.select(
      _db.transactions,
    )..where((t) => t.id.equals(deterministicTxId))).getSingleOrNull();

    if (forceDelete || amountIdr <= 0) {
      if (existing != null && !existing.isDeleted) {
        await softDeleteTransaction(deterministicTxId);
      }
      return;
    }

    final resolvedWalletId = (walletId != null && walletId.isNotEmpty)
        ? walletId
        : 'wallet-default-tunai';

    await saveTransaction(
      id: deterministicTxId,
      type: 'expense',
      amountIdr: amountIdr,
      category: category,
      walletId: resolvedWalletId,
      transactionDate: serviceDate,
      note: descriptionNote,
      linkedSourceType: 'vehicle_log',
      linkedSourceId: vehicleLogId,
    );
  }

  /// Creates a CC / PayLater installment plan, reserves the principal against
  /// the credit wallet limit, and generates monthly `InstallmentPayments`.
  Future<String> createInstallmentPlan({
    required String creditWalletId,
    required String title,
    required String category,
    required int principalAmountIdr,
    required int totalMonths,
    required DateTime startDate,
    int? monthlyAmountOverrideIdr,
    String note = '',
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final profile = _readProfile();
    final planId = _uuid.v4();
    final months = totalMonths < 1 ? 1 : totalMonths;
    final monthly =
        monthlyAmountOverrideIdr ?? (principalAmountIdr / months).ceil();

    final wallet = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(creditWalletId))).getSingleOrNull();
    final dueDay = (wallet?.dueDay ?? startDate.day).clamp(1, 28);
    final firstDue = DateTime(startDate.year, startDate.month + 1, dueDay);

    await _db.transaction(() async {
      await _db
          .into(_db.installmentPlans)
          .insert(
            InstallmentPlansCompanion.insert(
              id: planId,
              walletId: creditWalletId,
              title: title.trim(),
              principalAmountIdr: principalAmountIdr,
              monthlyAmountIdr: monthly,
              totalMonths: months,
              paidMonths: const Value(0),
              startDate: startDate.millisecondsSinceEpoch,
              firstDueDate: firstDue.millisecondsSinceEpoch,
              note: Value(note.trim()),
              createdAt: nowMs,
              updatedAt: nowMs,
              hlc: _hlc.now(),
              authorId: profile.deviceId,
              authorName: profile.displayName,
            ),
          );

      for (var i = 1; i <= months; i++) {
        final due = DateTime(firstDue.year, firstDue.month + (i - 1), dueDay);
        await _db
            .into(_db.installmentPayments)
            .insert(
              InstallmentPaymentsCompanion.insert(
                id: 'inst-$planId-$i',
                planId: planId,
                installmentNumber: i,
                dueDate: due.millisecondsSinceEpoch,
                amountIdr: monthly,
                createdAt: nowMs,
                updatedAt: nowMs,
                hlc: _hlc.now(),
                authorId: profile.deviceId,
                authorName: profile.displayName,
              ),
            );
      }

      // Reserve principal on CC / PayLater wallet limit
      await saveTransaction(
        id: 'tx-plan-$planId',
        type: 'expense',
        amountIdr: principalAmountIdr,
        category: category,
        walletId: creditWalletId,
        transactionDate: startDate,
        note: 'Cicilan ${months}x: ${title.trim()}${note.trim().isNotEmpty ? ' — ${note.trim()}' : ''}',
        linkedSourceType: 'installment_plan',
        linkedSourceId: planId,
      );
    });

    return planId;
  }

  Stream<List<InstallmentPlanDetail>> watchActiveInstallmentPlans() {
    return _db
        .customSelect(
          '''
          SELECT p.*, w.name AS wallet_name
          FROM installment_plans p
          LEFT JOIN wallets w ON w.id = p.wallet_id
          WHERE p.is_deleted = 0
          ORDER BY p.start_date DESC
          ''',
          readsFrom: {
            _db.installmentPlans,
            _db.installmentPayments,
            _db.wallets,
          },
        )
        .watch()
        .asyncMap((rows) async {
          final out = <InstallmentPlanDetail>[];
          for (final r in rows) {
            final plan = _db.installmentPlans.map(r.data);
            final walletName =
                r.readNullable<String>('wallet_name') ?? 'CC / PayLater';
            final payments =
                await (_db.select(_db.installmentPayments)
                      ..where(
                        (x) =>
                            x.planId.equals(plan.id) &
                            x.isDeleted.equals(false),
                      )
                      ..orderBy([
                        (x) => OrderingTerm.asc(x.installmentNumber),
                      ]))
                    .get();
            out.add(
              InstallmentPlanDetail(
                plan: plan,
                walletName: walletName,
                payments: payments,
              ),
            );
          }
          return out;
        });
  }

  /// Pays one installment from a cash/bank wallet and restores the CC/PayLater limit.
  Future<void> payInstallment({
    required InstallmentPlan plan,
    required InstallmentPayment payment,
    required String sourceCashWalletId,
  }) async {
    if (payment.isPaid) return;
    final now = DateTime.now();
    final nowMs = now.millisecondsSinceEpoch;
    final profile = _readProfile();

    await _db.transaction(() async {
      // 1. Deduct from Bank/Cash wallet
      final payTxId = await saveTransaction(
        type: 'expense',
        amountIdr: payment.amountIdr,
        category: 'Bayar Cicilan / Tagihan',
        walletId: sourceCashWalletId,
        transactionDate: now,
        note:
            'Cicilan ${payment.installmentNumber}/${plan.totalMonths}: ${plan.title}',
        linkedSourceType: 'installment_payment',
        linkedSourceId: payment.id,
      );

      // 2. Credit back to CC/PayLater wallet so remaining limit increases
      await saveTransaction(
        id: 'tx-repay-${payment.id}',
        type: 'income',
        amountIdr: payment.amountIdr,
        category: 'Pelunasan CC / PayLater',
        walletId: plan.walletId,
        transactionDate: now,
        note:
            'Pelunasan cicilan ${payment.installmentNumber}/${plan.totalMonths}: ${plan.title}',
        linkedSourceType: 'credit_repayment',
        linkedSourceId: payment.id,
      );

      // 3. Mark payment paid & increment plan.paidMonths
      await (_db.update(
        _db.installmentPayments,
      )..where((p) => p.id.equals(payment.id))).write(
        InstallmentPaymentsCompanion(
          isPaid: const Value(true),
          paidAt: Value(nowMs),
          paymentTxId: Value(payTxId),
          updatedAt: Value(nowMs),
          hlc: Value(_hlc.now()),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
        ),
      );

      await (_db.update(
        _db.installmentPlans,
      )..where((p) => p.id.equals(plan.id))).write(
        InstallmentPlansCompanion(
          paidMonths: Value(plan.paidMonths + 1),
          updatedAt: Value(nowMs),
          hlc: Value(_hlc.now()),
          authorId: Value(profile.deviceId),
          authorName: Value(profile.displayName),
        ),
      );
    });
  }

  /// Reassigns all locally authored records (matching `deviceId`) to `newRole`
  /// and bumps their HLC so the corrected ownership syncs to the partner phone.
  Future<void> reassignDeviceRecordsToRole({
    required String deviceId,
    required String newRole,
  }) async {
    const tables = [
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
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    await _db.transaction(() async {
      for (final tbl in tables) {
        final rows = await _db
            .customSelect(
              'SELECT id FROM $tbl WHERE author_id = ? AND author_name != ?',
              variables: [
                Variable.withString(deviceId),
                Variable.withString(newRole),
              ],
            )
            .get();
        for (final r in rows) {
          final id = r.read<String>('id');
          await _db.customStatement(
            'UPDATE $tbl SET author_name = ?, updated_at = ?, hlc = ? WHERE id = ?',
            [newRole, nowMs, _hlc.now(), id],
          );
        }
      }
    });
    _db.markTablesUpdated(_db.allTables);
  }

  /// Creates a manual reconciliation adjustment transaction so the wallet's
  /// live balance matches `actualBalanceIdr`, tagged for 2-way sync.
  Future<bool> reconcileWalletBalance({
    required WalletWithBalance walletWithBalance,
    required int actualBalanceIdr,
    String note = '',
  }) async {
    final diff = actualBalanceIdr - walletWithBalance.currentBalanceIdr;
    if (diff == 0) return false;
    await saveTransaction(
      type: diff > 0 ? 'income' : 'expense',
      amountIdr: diff.abs(),
      category: 'Rekonsiliasi Saldo',
      walletId: walletWithBalance.wallet.id,
      transactionDate: DateTime.now(),
      note: note.trim().isNotEmpty
          ? 'Rekonsiliasi Manual: ${note.trim()}'
          : 'Rekonsiliasi Manual (Penyesuaian Saldo Aktual)',
      linkedSourceType: 'manual_reconciliation',
      linkedSourceId: walletWithBalance.wallet.id,
    );
    return true;
  }

  /// Transfers funds between two wallets (e.g. ATM withdrawal BCA -> Tunai)
  /// without counting as monthly income or spending.
  Future<String> createWalletTransfer({
    required String fromWalletId,
    required String toWalletId,
    required int amountIdr,
    required DateTime transactionDate,
    String note = '',
  }) async {
    final transferGroupId = _uuid.v4();
    final fromW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(fromWalletId))).getSingleOrNull();
    final toW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(toWalletId))).getSingleOrNull();
    final fromName = fromW?.name ?? 'Dompet Asal';
    final toName = toW?.name ?? 'Dompet Tujuan';
    final cleanNote = note.trim();

    await _db.transaction(() async {
      await saveTransaction(
        id: 'tx-trf-out-$transferGroupId',
        type: 'expense',
        amountIdr: amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: fromWalletId,
        transactionDate: transactionDate,
        note: cleanNote.isNotEmpty
            ? 'Ke $toName • $cleanNote'
            : 'Pindah saldo ke $toName',
        linkedSourceType: 'wallet_transfer_out',
        linkedSourceId: transferGroupId,
      );
      await saveTransaction(
        id: 'tx-trf-in-$transferGroupId',
        type: 'income',
        amountIdr: amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: toWalletId,
        transactionDate: transactionDate,
        note: cleanNote.isNotEmpty
            ? 'Dari $fromName • $cleanNote'
            : 'Terima saldo dari $fromName',
        linkedSourceType: 'wallet_transfer_in',
        linkedSourceId: transferGroupId,
      );
    });
    return transferGroupId;
  }

  /// Reconciles an existing withdrawal expense (e.g. ATM withdrawal from BCA)
  /// into a wallet-to-wallet transfer to [toWalletId] (e.g. Tunai) so it stops
  /// counting as spending and credits the destination pocket.
  Future<String> convertExpenseToTransfer({
    required FinanceTransaction expenseTx,
    required String toWalletId,
    String? noteOverride,
  }) async {
    final transferGroupId = _uuid.v4();
    final fromW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(expenseTx.walletId))).getSingleOrNull();
    final toW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(toWalletId))).getSingleOrNull();
    final fromName = fromW?.name ?? 'Dompet Asal';
    final toName = toW?.name ?? 'Dompet Tujuan';
    final baseNote = (noteOverride ?? expenseTx.note).trim();
    final txDate = DateTime.fromMillisecondsSinceEpoch(
      expenseTx.transactionDate,
    );

    await _db.transaction(() async {
      await saveTransaction(
        id: expenseTx.id,
        type: 'expense',
        amountIdr: expenseTx.amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: expenseTx.walletId,
        transactionDate: txDate,
        note: baseNote.isNotEmpty
            ? 'Ke $toName • $baseNote'
            : 'Pindah saldo ke $toName',
        linkedSourceType: 'wallet_transfer_out',
        linkedSourceId: transferGroupId,
      );
      await saveTransaction(
        id: 'tx-trf-in-$transferGroupId',
        type: 'income',
        amountIdr: expenseTx.amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: toWalletId,
        transactionDate: txDate,
        note: baseNote.isNotEmpty
            ? 'Dari $fromName • $baseNote'
            : 'Terima saldo dari $fromName',
        linkedSourceType: 'wallet_transfer_in',
        linkedSourceId: transferGroupId,
      );
    });
    return transferGroupId;
  }

  /// Reconciles an existing cash-in (`income`) transaction (e.g. recorded as
  /// income on Tunai when it was actually withdrawn from BCA) into a transfer
  /// from [fromWalletId] -> `incomeTx.walletId`. Keeps destination balance
  /// unchanged, removes it from monthly income, and deducts [fromWalletId].
  Future<String> convertIncomeToTransfer({
    required FinanceTransaction incomeTx,
    required String fromWalletId,
    String? noteOverride,
  }) async {
    final transferGroupId = _uuid.v4();
    final fromW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(fromWalletId))).getSingleOrNull();
    final toW = await (_db.select(
      _db.wallets,
    )..where((w) => w.id.equals(incomeTx.walletId))).getSingleOrNull();
    final fromName = fromW?.name ?? 'Dompet Asal';
    final toName = toW?.name ?? 'Dompet Tujuan';
    final baseNote = (noteOverride ?? incomeTx.note).trim();
    final txDate = DateTime.fromMillisecondsSinceEpoch(
      incomeTx.transactionDate,
    );

    await _db.transaction(() async {
      await saveTransaction(
        id: 'tx-trf-out-$transferGroupId',
        type: 'expense',
        amountIdr: incomeTx.amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: fromWalletId,
        transactionDate: txDate,
        note: baseNote.isNotEmpty
            ? 'Ke $toName • $baseNote'
            : 'Pindah saldo ke $toName',
        linkedSourceType: 'wallet_transfer_out',
        linkedSourceId: transferGroupId,
      );
      await saveTransaction(
        id: incomeTx.id,
        type: 'income',
        amountIdr: incomeTx.amountIdr,
        category: 'Pindah Saldo / Tarik Tunai',
        walletId: incomeTx.walletId,
        transactionDate: txDate,
        note: baseNote.isNotEmpty
            ? 'Dari $fromName • $baseNote'
            : 'Terima saldo dari $fromName',
        linkedSourceType: 'wallet_transfer_in',
        linkedSourceId: transferGroupId,
      );
    });
    return transferGroupId;
  }

  /// Manually re-tags a transaction's owner ('Suami' / 'Istri') and bumps HLC
  /// so the corrected tag syncs to the partner phone.
  Future<void> manualRetagTransactionOwner({
    required String txId,
    required String newOwnerRole,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    await (_db.update(
      _db.transactions,
    )..where((t) => t.id.equals(txId))).write(
      TransactionsCompanion(
        authorName: Value(newOwnerRole),
        updatedAt: Value(nowMs),
        hlc: Value(_hlc.now()),
      ),
    );
    _db.markTablesUpdated({_db.transactions});
  }
}

final financeRepositoryProvider = Provider<FinanceRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final hlc = ref.watch(hlcClockProvider);
  return FinanceRepository(
    db: db,
    hlc: hlc,
    readProfile: () => ref.read(deviceProfileProvider),
  );
});
