import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../database/app_database.dart';
import '../data/finance_repository.dart';
import 'widgets/expense_breakdown_sheet.dart';
import 'widgets/wallet_mutations_sheet.dart';

class FinanceScreen extends ConsumerStatefulWidget {
  const FinanceScreen({super.key});

  @override
  ConsumerState<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends ConsumerState<FinanceScreen> {
  late DateTime _selectedMonth;
  String _authorFilter = 'Semua'; // 'Semua' | 'Suami' | 'Istri'
  String? _categoryFilter;
  String? _walletFilter;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = DateTime(now.year, now.month, 1);
  }

  void _shiftMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(
        _selectedMonth.year,
        _selectedMonth.month + delta,
        1,
      );
      _categoryFilter = null;
      _walletFilter = null;
    });
  }

  void _openExpenseBreakdownDetail({
    required BuildContext context,
    required FinanceRepository repo,
    required List<WalletWithBalance> wallets,
    required Map<String, String> walletMap,
    required Map<String, int> byCategory,
    required int totalExpense,
    required List<FinanceTransaction> txs,
    required bool isReadOnlyPartnerTab,
    required String profileRole,
    String? initialCategory,
  }) {
    final expenseTxs = txs
        .where(
          (t) => t.type == 'expense' && t.linkedSourceType != 'credit_repayment',
        )
        .toList();
    final filterLabel = _authorFilter == 'Semua' ? 'Gabungan' : _authorFilter;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ExpenseBreakdownSheet(
        monthLabel: IdFormatters.monthYear(_selectedMonth),
        authorFilterLabel: filterLabel,
        byCategory: byCategory,
        totalExpense: totalExpense,
        expenseTransactions: expenseTxs,
        walletMap: walletMap,
        initialCategory: initialCategory,
        canModifyTx: (tx) =>
            !isReadOnlyPartnerTab &&
            tx.authorName.toLowerCase().contains(profileRole.toLowerCase()),
        onEditTx: (tx) => _showTransactionSheet(
          context,
          repo,
          wallets.map((e) => e.wallet).toList(),
          existing: tx,
        ),
        onFilterCategory: (cat) => setState(() => _categoryFilter = cat),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(financeRepositoryProvider);
    final profile = ref.watch(deviceProfileProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keuangan Rumah'),
        actions: [
          IconButton(
            tooltip: 'Rekonsiliasi Manual & Koreksi Label',
            icon: const Icon(Icons.balance_outlined),
            onPressed: () => _showManualReconDialog(context, repo),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ActionChip(
              avatar: Icon(
                profile.role == 'Istri' ? Icons.face_3 : Icons.face,
                size: 18,
              ),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    profile.displayName,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.edit_outlined, size: 13),
                ],
              ),
              tooltip: 'Ganti Profil HP Ini (Suami / Istri)',
              visualDensity: VisualDensity.compact,
              onPressed: () => _showProfileSwitcherDialog(context, repo),
            ),
          ),
        ],
      ),
      body: StreamBuilder<List<WalletWithBalance>>(
        stream: repo.watchWalletsWithBalances(),
        builder: (context, walletSnap) {
          final wallets = walletSnap.data ?? const <WalletWithBalance>[];
          final walletMap = {
            for (final w in wallets) w.wallet.id: w.wallet.name,
          };
          final cashWallets = wallets
              .where(
                (w) =>
                    !w.isCreditAccount &&
                    FinanceRepository.canUseWallet(w.wallet, profile.role),
              )
              .map((w) => w.wallet)
              .toList();

          return StreamBuilder<List<FinanceTransaction>>(
            stream: repo.watchTransactionsForMonth(
              year: _selectedMonth.year,
              month: _selectedMonth.month,
              roleOrAuthorFilter: _authorFilter,
            ),
            builder: (context, txSnap) {
              final txs = txSnap.data ?? const <FinanceTransaction>[];
              var monthIncome = 0;
              var monthExpense = 0;
              final byCategory = <String, int>{};

              for (final tx in txs) {
                if (FinanceRepository.isInternalTransfer(tx)) continue;
                if (tx.type == 'income') {
                  monthIncome += tx.amountIdr;
                } else {
                  monthExpense += tx.amountIdr;
                  byCategory[tx.category] =
                      (byCategory[tx.category] ?? 0) + tx.amountIdr;
                }
              }

              final isReadOnlyPartnerTab =
                  _authorFilter != 'Semua' && _authorFilter != profile.role;
              final visibleWallets = _authorFilter == 'Semua'
                  ? wallets
                  : wallets
                        .where(
                          (wb) => FinanceRepository.canUseWallet(
                            wb.wallet,
                            _authorFilter,
                          ),
                        )
                        .toList();
              final totalVisibleBalance = visibleWallets
                  .where((w) => !w.isCreditAccount)
                  .fold<int>(0, (sum, w) => sum + w.currentBalanceIdr);

              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  // Month Picker & Spouse Filter
                  Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () => _shiftMonth(-1),
                        icon: const Icon(Icons.chevron_left),
                        tooltip: 'Bulan Sebelumnya',
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            IdFormatters.monthYear(_selectedMonth),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: () => _shiftMonth(1),
                        icon: const Icon(Icons.chevron_right),
                        tooltip: 'Bulan Berikutnya',
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'Semua',
                        label: Text('Gabungan'),
                        icon: Icon(Icons.people_alt_outlined, size: 18),
                      ),
                      ButtonSegment(
                        value: 'Suami',
                        label: Text('Suami'),
                        icon: Icon(Icons.person_outline, size: 18),
                      ),
                      ButtonSegment(
                        value: 'Istri',
                        label: Text('Istri'),
                        icon: Icon(Icons.person_2_outlined, size: 18),
                      ),
                    ],
                    selected: {_authorFilter},
                    onSelectionChanged: (s) {
                      setState(() {
                        _authorFilter = s.first;
                        _categoryFilter = null;
                        _walletFilter = null;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  if (isReadOnlyPartnerTab) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.visibility_outlined,
                            size: 18,
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Mode Lihat Saja: Anda melihat catatan $_authorFilter (HP ini berprofil ${profile.role}).',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  // Summary Card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primary,
                          theme.colorScheme.tertiary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _authorFilter == 'Semua'
                              ? 'Total Saldo Seluruh Dompet'
                              : 'Total Saldo Dompet ($_authorFilter & Bersama)',
                          style: TextStyle(
                            color: theme.colorScheme.onPrimary.withValues(
                              alpha: 0.85,
                            ),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          IdFormatters.rupiah(totalVisibleBalance),
                          style: TextStyle(
                            color: theme.colorScheme.onPrimary,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const Divider(color: Colors.white24, height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: _SummaryMetric(
                                label: 'Pemasukan',
                                value: IdFormatters.rupiah(monthIncome),
                                icon: Icons.south_west_rounded,
                                accent: const Color(0xFF86EFAC),
                              ),
                            ),
                            Expanded(
                              child: _SummaryMetric(
                                label: 'Pengeluaran',
                                value: IdFormatters.rupiah(monthExpense),
                                icon: Icons.north_east_rounded,
                                accent: const Color(0xFFFCA5A5),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Selisih Bulan Ini: ${IdFormatters.rupiah(monthIncome - monthExpense, showSign: true)}',
                          style: TextStyle(
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Wallets Horizontal Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dompet & Rekening',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!isReadOnlyPartnerTab && cashWallets.length >= 2)
                            TextButton.icon(
                              onPressed: () => _showTransferDialog(
                                context,
                                repo,
                                cashWallets,
                              ),
                              icon: const Icon(
                                Icons.swap_horiz_rounded,
                                size: 18,
                              ),
                              label: const Text('Pindah'),
                            ),
                          TextButton.icon(
                            onPressed: () => _showWalletDialog(context, repo),
                            icon: const Icon(Icons.add_card_outlined, size: 18),
                            label: const Text('Dompet'),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 92,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: visibleWallets.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, idx) {
                        final wb = visibleWallets[idx];
                        final canEditWallet = FinanceRepository.canUseWallet(
                          wb.wallet,
                          profile.role,
                        );
                        return InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => _openWalletMutationsSheet(
                            context: context,
                            repo: repo,
                            wb: wb,
                            wallets: wallets,
                            cashWallets: cashWallets,
                            canEditWallet:
                                canEditWallet && !isReadOnlyPartnerTab,
                            isReadOnlyPartnerTab: isReadOnlyPartnerTab,
                            profileRole: profile.role,
                          ),
                          child: Container(
                            width: 176,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        wb.wallet.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    _AuthorBadge(
                                      authorName: wb.wallet.ownerRole,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                if (wb.isCreditAccount) ...[
                                  Text(
                                    'Sisa: ${IdFormatters.rupiah(wb.remainingLimitIdr)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.colorScheme.tertiary,
                                    ),
                                  ),
                                  Text(
                                    'Terpakai ${IdFormatters.rupiah(wb.usedCreditIdr)}${wb.wallet.dueDay != null ? ' • JT tgl ${wb.wallet.dueDay}' : ''}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ] else
                                  Text(
                                    IdFormatters.rupiah(wb.currentBalanceIdr),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: wb.currentBalanceIdr >= 0
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.error,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Active CC / PayLater Installments Section
                  StreamBuilder<List<InstallmentPlanDetail>>(
                    stream: repo.watchActiveInstallmentPlans(),
                    builder: (context, planSnap) {
                      final plans = (planSnap.data ?? const [])
                          .where((p) => p.nextUnpaid != null)
                          .toList();
                      if (plans.isEmpty) return const SizedBox.shrink();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Text(
                            'Cicilan & Tagihan CC / PayLater (${plans.length})',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...plans.map((detail) {
                            final next = detail.nextUnpaid!;
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(
                                  color: theme.colorScheme.outlineVariant,
                                ),
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor:
                                      theme.colorScheme.tertiaryContainer,
                                  child: Icon(
                                    Icons.credit_card,
                                    color:
                                        theme.colorScheme.onTertiaryContainer,
                                    size: 19,
                                  ),
                                ),
                                title: Text(
                                  detail.plan.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                subtitle: Text(
                                  '${detail.walletName} • Cicilan ${next.installmentNumber}/${detail.plan.totalMonths} (${IdFormatters.rupiah(next.amountIdr)})\nJatuh tempo: ${IdFormatters.dateShort(DateTime.fromMillisecondsSinceEpoch(next.dueDate))} • Sisa total: ${IdFormatters.rupiah(detail.remainingAmountIdr)}',
                                  style: const TextStyle(fontSize: 11.5),
                                ),
                                trailing: isReadOnlyPartnerTab
                                    ? null
                                    : FilledButton.tonal(
                                        onPressed: () =>
                                            _showPayInstallmentDialog(
                                              context,
                                              repo,
                                              detail,
                                              cashWallets,
                                            ),
                                        child: const Text('Bayar'),
                                      ),
                              ),
                            );
                          }),
                        ],
                      );
                    },
                  ),

                  // Spending Category Breakdown Chart
                  if (byCategory.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    _CategoryBreakdownCard(
                      byCategory: byCategory,
                      totalExpense: monthExpense,
                      onTapOverall: () => _openExpenseBreakdownDetail(
                        context: context,
                        repo: repo,
                        wallets: wallets,
                        walletMap: walletMap,
                        byCategory: byCategory,
                        totalExpense: monthExpense,
                        txs: txs,
                        isReadOnlyPartnerTab: isReadOnlyPartnerTab,
                        profileRole: profile.role,
                      ),
                      onTapCategory: (cat) => _openExpenseBreakdownDetail(
                        context: context,
                        repo: repo,
                        wallets: wallets,
                        walletMap: walletMap,
                        byCategory: byCategory,
                        totalExpense: monthExpense,
                        txs: txs,
                        isReadOnlyPartnerTab: isReadOnlyPartnerTab,
                        profileRole: profile.role,
                        initialCategory: cat,
                      ),
                    ),
                  ],

                  const SizedBox(height: 18),
                  Builder(
                    builder: (context) {
                      final displayedTxs = txs.where((t) {
                        if (_categoryFilter != null &&
                            t.category != _categoryFilter) {
                          return false;
                        }
                        if (_walletFilter != null &&
                            t.walletId != _walletFilter) {
                          return false;
                        }
                        return true;
                      }).toList();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Riwayat Kronologis (${displayedTxs.length})',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          if (_categoryFilter != null ||
                              _walletFilter != null) ...[
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                if (_walletFilter != null)
                                  InputChip(
                                    label: Text(
                                      walletMap[_walletFilter!] ?? 'Dompet',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    avatar: const Icon(
                                      Icons.account_balance_wallet_outlined,
                                      size: 16,
                                    ),
                                    visualDensity: VisualDensity.compact,
                                    onDeleted: () =>
                                        setState(() => _walletFilter = null),
                                  ),
                                if (_categoryFilter != null)
                                  InputChip(
                                    label: Text(
                                      _categoryFilter!,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    avatar: const Icon(
                                      Icons.filter_list,
                                      size: 16,
                                    ),
                                    visualDensity: VisualDensity.compact,
                                    onDeleted: () =>
                                        setState(() => _categoryFilter = null),
                                  ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 8),
                          if (displayedTxs.isEmpty)
                            Card(
                              elevation: 0,
                              color: theme.colorScheme.surfaceContainerLow,
                              child: Padding(
                                padding: const EdgeInsets.all(28),
                                child: Column(
                                  children: [
                                    const Icon(
                                      Icons.receipt_long_outlined,
                                      size: 42,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      (_categoryFilter != null ||
                                              _walletFilter != null)
                                          ? 'Tidak ada transaksi untuk filter yang dipilih.'
                                          : 'Belum ada catatan pemasukan atau pengeluaran pada bulan ini.',
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            )
                          else
                            ...displayedTxs.map((tx) {
                      final isIncome = tx.type == 'income';
                      final isTransfer =
                          tx.linkedSourceType == 'wallet_transfer_out' ||
                          tx.linkedSourceType == 'wallet_transfer_in';
                      final isVehicleLinked =
                          tx.linkedSourceType == 'vehicle_log';
                      final walletName =
                          walletMap[tx.walletId] ?? 'Dompet Rumah';

                      final canModifyTx =
                          !isReadOnlyPartnerTab &&
                          tx.authorName.toLowerCase().contains(
                            profile.role.toLowerCase(),
                          );

                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                        child: ListTile(
                          onTap: canModifyTx
                              ? () => _showTransactionSheet(
                                  context,
                                  repo,
                                  wallets.map((e) => e.wallet).toList(),
                                  existing: tx,
                                )
                              : null,
                          leading: CircleAvatar(
                            backgroundColor: isTransfer
                                ? theme.colorScheme.primaryContainer
                                : (isIncome
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFFEE2E2)),
                            child: Icon(
                              isTransfer
                                  ? Icons.swap_horiz_rounded
                                  : (isVehicleLinked
                                        ? Icons.two_wheeler_rounded
                                        : (isIncome
                                              ? Icons.trending_up_rounded
                                              : Icons.shopping_bag_outlined)),
                              color: isTransfer
                                  ? theme.colorScheme.primary
                                  : (isIncome
                                        ? const Color(0xFF15803D)
                                        : const Color(0xFFB91C1C)),
                              size: 20,
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  tx.category,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Text(
                                IdFormatters.rupiah(
                                  isIncome ? tx.amountIdr : -tx.amountIdr,
                                  showSign: true,
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                  color: isIncome
                                      ? const Color(0xFF15803D)
                                      : const Color(0xFFB91C1C),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (tx.note.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text(
                                    tx.note,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    IdFormatters.dateTimeShort(
                                      DateTime.fromMillisecondsSinceEpoch(
                                        tx.transactionDate,
                                      ),
                                    ),
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  Text(
                                    '• $walletName',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  _AuthorBadge(authorName: tx.authorName),
                                  if (isVehicleLinked)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            theme.colorScheme.tertiaryContainer,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        'Kendaraan',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: theme
                                              .colorScheme
                                              .onTertiaryContainer,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          trailing: canModifyTx
                              ? IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    size: 20,
                                  ),
                                  tooltip: 'Hapus',
                                  onPressed: () async {
                                    final ok = await showDialog<bool>(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        title: const Text('Hapus Catatan?'),
                                        content: Text(
                                          'Hapus "${tx.category}" sebesar ${IdFormatters.rupiah(tx.amountIdr)}?',
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(ctx, false),
                                            child: const Text('Batal'),
                                          ),
                                          FilledButton(
                                            onPressed: () =>
                                                Navigator.pop(ctx, true),
                                            child: const Text('Hapus'),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (ok == true) {
                                      await repo.softDeleteTransaction(tx.id);
                                    }
                                  },
                                )
                              : null,
                        ),
                      );
                    }),
                        ],
                      );
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: (_authorFilter != 'Semua' &&
              _authorFilter != profile.role)
          ? null
          : StreamBuilder<List<Wallet>>(
              stream: repo.watchActiveWallets(),
              builder: (context, snap) {
                final wallets = snap.data ?? const <Wallet>[];
                return FloatingActionButton.extended(
                  onPressed: () => _showTransactionSheet(context, repo, wallets),
                  icon: const Icon(Icons.add),
                  label: const Text('Catat Keuangan'),
                );
              },
            ),
    );
  }

  Future<void> _showManualReconDialog(
    BuildContext context,
    FinanceRepository repo,
  ) async {
    final profile = ref.read(deviceProfileProvider);
    final wallets = (await repo.watchWalletsWithBalances().first)
        .where(
          (wb) =>
              !wb.isCreditAccount &&
              FinanceRepository.canUseWallet(wb.wallet, profile.role),
        )
        .toList();
    final monthTxs = await repo
        .watchTransactionsForMonth(
          year: _selectedMonth.year,
          month: _selectedMonth.month,
          roleOrAuthorFilter: 'Semua',
        )
        .first;
    if (!context.mounted) return;

    WalletWithBalance? selectedWallet = wallets.isNotEmpty
        ? wallets.first
        : null;
    final actualCtrl = TextEditingController(
      text: selectedWallet != null
          ? IdFormatters.digitsOnlyFormatted(selectedWallet.currentBalanceIdr)
          : '',
    );
    final nominalCtrl = TextEditingController();
    final reconNoteCtrl = TextEditingController();
    var useNominalMode = false;
    var deductNominal = true;

    await showDialog<void>(
      context: context,
      builder: (ctx) => DefaultTabController(
        length: 2,
        child: StatefulBuilder(
          builder: (ctx, setLocal) {
            final actualVal = IdFormatters.parseDigits(actualCtrl.text);
            final nominalVal = IdFormatters.parseDigits(nominalCtrl.text);
            final diff = selectedWallet == null
                ? 0
                : (useNominalMode
                      ? (deductNominal ? -nominalVal : nominalVal)
                      : actualVal - selectedWallet!.currentBalanceIdr);

            return AlertDialog(
              title: const Text('Rekonsiliasi Manual & Koreksi'),
              content: SizedBox(
                width: 340,
                height: 360,
                child: Column(
                  children: [
                    const TabBar(
                      tabs: [
                        Tab(text: 'Saldo Dompet'),
                        Tab(text: 'Tag Suami/Istri'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: TabBarView(
                        children: [
                          // Tab 1: Balance Reconciliation
                          SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (wallets.isEmpty)
                                  const Text('Belum ada dompet yang tersedia.')
                                else ...[
                                  DropdownButtonFormField<String>(
                                    initialValue: selectedWallet!.wallet.id,
                                    decoration: const InputDecoration(
                                      labelText: 'Pilih Dompet',
                                      border: OutlineInputBorder(),
                                    ),
                                    items: wallets
                                        .map(
                                          (wb) => DropdownMenuItem(
                                            value: wb.wallet.id,
                                            child: Text(
                                              '${wb.wallet.name} (${IdFormatters.rupiah(wb.currentBalanceIdr)})',
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (id) {
                                      if (id == null) return;
                                      final found = wallets.firstWhere(
                                        (w) => w.wallet.id == id,
                                      );
                                      setLocal(() {
                                        selectedWallet = found;
                                        actualCtrl.text =
                                            IdFormatters.digitsOnlyFormatted(
                                              found.currentBalanceIdr,
                                            );
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 10),
                                  SegmentedButton<bool>(
                                    segments: const [
                                      ButtonSegment(
                                        value: false,
                                        label: Text('Saldo Aktual'),
                                      ),
                                      ButtonSegment(
                                        value: true,
                                        label: Text('Nominal (+/-)'),
                                      ),
                                    ],
                                    selected: {useNominalMode},
                                    onSelectionChanged: (s) => setLocal(
                                      () => useNominalMode = s.first,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  if (!useNominalMode)
                                    TextField(
                                      controller: actualCtrl,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        IdrCurrencyInputFormatter(),
                                      ],
                                      onChanged: (_) => setLocal(() {}),
                                      decoration: const InputDecoration(
                                        labelText: 'Saldo Aktual di Rekening/Dompet',
                                        prefixText: 'Rp ',
                                        border: OutlineInputBorder(),
                                      ),
                                    )
                                  else ...[
                                    SegmentedButton<bool>(
                                      segments: const [
                                        ButtonSegment(
                                          value: true,
                                          label: Text('Potong (-)'),
                                        ),
                                        ButtonSegment(
                                          value: false,
                                          label: Text('Tambah (+)'),
                                        ),
                                      ],
                                      selected: {deductNominal},
                                      onSelectionChanged: (s) => setLocal(
                                        () => deductNominal = s.first,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    TextField(
                                      controller: nominalCtrl,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        IdrCurrencyInputFormatter(),
                                      ],
                                      onChanged: (_) => setLocal(() {}),
                                      decoration: InputDecoration(
                                        labelText: deductNominal
                                            ? 'Nominal Potong Saldo'
                                            : 'Nominal Tambah Saldo',
                                        prefixText: 'Rp ',
                                        border: const OutlineInputBorder(),
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 8),
                                  Text(
                                    diff == 0
                                        ? 'Saldo sudah cocok (Selisih Rp 0)'
                                        : 'Penyesuaian: ${IdFormatters.rupiah(diff, showSign: true)} → Saldo akhir ${IdFormatters.rupiah(selectedWallet!.currentBalanceIdr + diff)}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: diff == 0
                                          ? Colors.green
                                          : Colors.orange.shade800,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  TextField(
                                    controller: reconNoteCtrl,
                                    decoration: const InputDecoration(
                                      labelText: 'Catatan Rekonsiliasi',
                                      hintText: 'Mis. Biaya admin / selisih hitung',
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  FilledButton.icon(
                                    onPressed: diff == 0
                                        ? null
                                        : () async {
                                            await repo.reconcileWalletBalance(
                                              walletWithBalance:
                                                  selectedWallet!,
                                              actualBalanceIdr:
                                                  selectedWallet!
                                                      .currentBalanceIdr +
                                                  diff,
                                              note: reconNoteCtrl.text,
                                            );
                                            if (ctx.mounted) {
                                              Navigator.pop(ctx);
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Rekonsiliasi disimpan & siap disinkronkan!',
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                    icon: const Icon(Icons.check),
                                    label: const Text('Sesuaikan Saldo'),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          // Tab 2: Manual Re-tag Owner for Sync
                          monthTxs.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Belum ada transaksi bulan ini.',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: monthTxs.length,
                                  itemBuilder: (context, idx) {
                                    final tx = monthTxs[idx];
                                    final isWife = tx.authorName
                                        .toLowerCase()
                                        .contains('istri');
                                    final currentOwner = isWife
                                        ? 'Istri'
                                        : 'Suami';
                                    final targetOwner = isWife
                                        ? 'Suami'
                                        : 'Istri';
                                    return ListTile(
                                      dense: true,
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(
                                        '${tx.category} (${IdFormatters.rupiah(tx.amountIdr)})',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                      subtitle: Text(
                                        'Saat ini: $currentOwner • ${IdFormatters.dateShort(DateTime.fromMillisecondsSinceEpoch(tx.transactionDate))}',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                      trailing: TextButton(
                                        onPressed: () async {
                                          await repo
                                              .manualRetagTransactionOwner(
                                                txId: tx.id,
                                                newOwnerRole: targetOwner,
                                              );
                                          if (ctx.mounted) {
                                            Navigator.pop(ctx);
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Tag diubah ke $targetOwner & siap disinkronkan.',
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                        child: Text('Ubah -> $targetOwner'),
                                      ),
                                    );
                                  },
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Tutup'),
                ),
              ],
            );
          },
        ),
      ),
    );
    actualCtrl.dispose();
    nominalCtrl.dispose();
    reconNoteCtrl.dispose();
  }

  Future<void> _showProfileSwitcherDialog(
    BuildContext context,
    FinanceRepository repo,
  ) async {
    final profile = ref.read(deviceProfileProvider);
    var selectedRole = profile.role;
    var migrateExisting = true;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Profil Pengguna HP Ini'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Pilih apakah HP ini milik Suami atau Istri agar catatan terpisah rapi di tab Suami & Istri saat sinkronisasi.',
                style: TextStyle(fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'Suami',
                    label: Text('Suami'),
                    icon: Icon(Icons.face),
                  ),
                  ButtonSegment(
                    value: 'Istri',
                    label: Text('Istri'),
                    icon: Icon(Icons.face_3),
                  ),
                ],
                selected: {selectedRole},
                onSelectionChanged: (s) =>
                    setLocal(() => selectedRole = s.first),
              ),
              const SizedBox(height: 10),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: migrateExisting,
                onChanged: (v) =>
                    setLocal(() => migrateExisting = v ?? true),
                title: const Text(
                  'Pindahkan catatan lama dari HP ini ke profil baru',
                  style: TextStyle(fontSize: 12.5),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                await ref
                    .read(deviceProfileProvider.notifier)
                    .updateProfile(
                      profile.copyWith(
                        role: selectedRole,
                        displayName: selectedRole,
                        hasSelectedRole: true,
                      ),
                    );
                if (migrateExisting) {
                  await repo.reassignDeviceRecordsToRole(
                    deviceId: profile.deviceId,
                    newRole: selectedRole,
                  );
                }
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Profil HP ini diubah menjadi $selectedRole.'),
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPayInstallmentDialog(
    BuildContext context,
    FinanceRepository repo,
    InstallmentPlanDetail detail,
    List<Wallet> cashWallets,
  ) async {
    final next = detail.nextUnpaid;
    if (next == null) return;
    var sourceId = cashWallets.isNotEmpty
        ? cashWallets.first.id
        : 'wallet-default-tunai';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text('Bayar Cicilan ${next.installmentNumber}/${detail.plan.totalMonths}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${detail.plan.title} (${detail.walletName})',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text('Nominal: ${IdFormatters.rupiah(next.amountIdr)}'),
              const SizedBox(height: 12),
              if (cashWallets.isNotEmpty)
                DropdownButtonFormField<String>(
                  initialValue: cashWallets.any((w) => w.id == sourceId)
                      ? sourceId
                      : cashWallets.first.id,
                  decoration: const InputDecoration(
                    labelText: 'Bayar dari Dompet / Rekening',
                    border: OutlineInputBorder(),
                  ),
                  items: cashWallets
                      .map(
                        (w) => DropdownMenuItem(value: w.id, child: Text(w.name)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => sourceId = v);
                  },
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                await repo.payInstallment(
                  plan: detail.plan,
                  payment: next,
                  sourceCashWalletId: sourceId,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Bayar Sekarang'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showWalletDialog(
    BuildContext context,
    FinanceRepository repo, {
    WalletWithBalance? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.wallet.name ?? '');
    final initCtrl = TextEditingController(
      text: existing != null
          ? IdFormatters.digitsOnlyFormatted(existing.wallet.initialBalanceIdr)
          : '',
    );
    final limitCtrl = TextEditingController(
      text: existing != null && existing.wallet.creditLimitIdr > 0
          ? IdFormatters.digitsOnlyFormatted(existing.wallet.creditLimitIdr)
          : '',
    );
    final stmtDayCtrl = TextEditingController(
      text: existing?.wallet.statementDay?.toString() ?? '',
    );
    final dueDayCtrl = TextEditingController(
      text: existing?.wallet.dueDay?.toString() ?? '',
    );
    var walletType = existing?.wallet.walletType ?? 'bank';
    var ownerRole =
        existing?.wallet.ownerRole ?? ref.read(deviceProfileProvider).role;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) {
          final isCredit =
              walletType == 'credit_card' || walletType == 'paylater';
          return AlertDialog(
          title: Text(
            existing == null ? 'Tambah Dompet / CC / PayLater' : 'Edit Dompet',
          ),
          content: SingleChildScrollView(
            child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama (mis. BCA / CC Mandiri / SPayLater)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: walletType,
                decoration: const InputDecoration(
                  labelText: 'Jenis',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'cash', child: Text('Tunai')),
                  DropdownMenuItem(
                    value: 'bank',
                    child: Text('Rekening Bank / E-Wallet'),
                  ),
                  DropdownMenuItem(value: 'savings', child: Text('Tabungan')),
                  DropdownMenuItem(
                    value: 'credit_card',
                    child: Text('Kartu Kredit (CC)'),
                  ),
                  DropdownMenuItem(
                    value: 'paylater',
                    child: Text('PayLater / Cicilan'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => walletType = v);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: ownerRole,
                decoration: const InputDecoration(
                  labelText: 'Pemilik Dompet (Kantong)',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Suami', child: Text('Khusus Suami')),
                  DropdownMenuItem(value: 'Istri', child: Text('Khusus Istri')),
                  DropdownMenuItem(
                    value: 'Bersama',
                    child: Text('Bersama (Suami & Istri)'),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => ownerRole = v);
                },
              ),
              const SizedBox(height: 12),
              if (isCredit) ...[
                TextField(
                  controller: limitCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [IdrCurrencyInputFormatter()],
                  decoration: const InputDecoration(
                    labelText: 'Limit Kredit / PayLater (Rp)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: stmtDayCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Tgl Cetak (1-28)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: dueDayCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Tgl Jatuh Tempo',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ] else
                TextField(
                  controller: initCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [IdrCurrencyInputFormatter()],
                  decoration: const InputDecoration(
                    labelText: 'Saldo Awal (Rp)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                  ),
                ),
            ],
          ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                await repo.saveWallet(
                  id: existing?.wallet.id,
                  name: nameCtrl.text,
                  walletType: walletType,
                  ownerRole: ownerRole,
                  initialBalanceIdr: isCredit
                      ? 0
                      : IdFormatters.parseDigits(initCtrl.text),
                  creditLimitIdr: isCredit
                      ? IdFormatters.parseDigits(limitCtrl.text)
                      : 0,
                  statementDay: isCredit
                      ? int.tryParse(stmtDayCtrl.text.trim())
                      : null,
                  dueDay: isCredit
                      ? int.tryParse(dueDayCtrl.text.trim())
                      : null,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
        },
      ),
    );
  }

  Future<void> _showTransactionSheet(
    BuildContext context,
    FinanceRepository repo,
    List<Wallet> wallets, {
    FinanceTransaction? existing,
  }) async {
    final profile = ref.read(deviceProfileProvider);
    final allowedWallets = wallets
        .where((w) => FinanceRepository.canUseWallet(w, profile.role))
        .toList();
    var type = existing?.type ?? 'expense';
    final amountCtrl = TextEditingController(
      text: existing != null
          ? IdFormatters.digitsOnlyFormatted(existing.amountIdr)
          : '',
    );
    final noteCtrl = TextEditingController(text: existing?.note ?? '');
    var selectedCategory =
        existing?.category ??
        (type == 'income'
            ? FinanceRepository.incomeCategories.first
            : FinanceRepository.expenseCategories.first);
    final customCatCtrl = TextEditingController();
    var selectedWalletId =
        existing?.walletId ??
        (allowedWallets.isNotEmpty
            ? allowedWallets.first.id
            : 'wallet-default-tunai');
    var isInstallment = false;
    var tenorMonths = 3;
    final installmentTitleCtrl = TextEditingController();
    var txDateTime = existing != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.transactionDate)
        : DateTime.now();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) {
          final categories = type == 'income'
              ? FinanceRepository.incomeCategories
              : FinanceRepository.expenseCategories;
          if (!categories.contains(selectedCategory) &&
              customCatCtrl.text.isEmpty) {
            customCatCtrl.text = selectedCategory;
            selectedCategory = 'Lainnya';
          }

          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    existing == null
                        ? 'Catat Pemasukan / Pengeluaran'
                        : 'Edit Transaksi',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'expense',
                        label: Text('Pengeluaran'),
                        icon: Icon(Icons.remove_circle_outline),
                      ),
                      ButtonSegment(
                        value: 'income',
                        label: Text('Pemasukan'),
                        icon: Icon(Icons.add_circle_outline),
                      ),
                    ],
                    selected: {type},
                    onSelectionChanged: (s) {
                      setLocal(() {
                        type = s.first;
                        selectedCategory = type == 'income'
                            ? FinanceRepository.incomeCategories.first
                            : FinanceRepository.expenseCategories.first;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: amountCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [IdrCurrencyInputFormatter()],
                    autofocus: existing == null,
                    decoration: const InputDecoration(
                      labelText: 'Nominal (Rp)',
                      prefixText: 'Rp ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: categories.contains(selectedCategory)
                        ? selectedCategory
                        : 'Lainnya',
                    decoration: const InputDecoration(
                      labelText: 'Kategori',
                      border: OutlineInputBorder(),
                    ),
                    items: categories
                        .map(
                          (c) => DropdownMenuItem(value: c, child: Text(c)),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setLocal(() => selectedCategory = v);
                    },
                  ),
                  if (selectedCategory == 'Lainnya') ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: customCatCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nama Kategori Kustom (opsional)',
                        hintText: 'Mis. Langganan Gas / Servis AC',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  if (allowedWallets.isNotEmpty)
                    DropdownButtonFormField<String>(
                      initialValue:
                          allowedWallets.any((w) => w.id == selectedWalletId)
                          ? selectedWalletId
                          : allowedWallets.first.id,
                      decoration: InputDecoration(
                        labelText: 'Dompet (${profile.role} & Bersama)',
                        border: const OutlineInputBorder(),
                      ),
                      items: allowedWallets
                          .map(
                            (w) => DropdownMenuItem(
                              value: w.id,
                              child: Text('${w.name} (${w.ownerRole})'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setLocal(() => selectedWalletId = v);
                      },
                    ),
                  if (existing == null &&
                      type == 'expense' &&
                      allowedWallets.any(
                        (w) =>
                            w.id == selectedWalletId &&
                            (w.walletType == 'credit_card' ||
                                w.walletType == 'paylater'),
                      )) ...[
                    const SizedBox(height: 8),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Jadikan Cicilan Bulanan?'),
                      subtitle: const Text(
                        'Otomatis buat jadwal cicilan & potong limit CC/PayLater',
                        style: TextStyle(fontSize: 11.5),
                      ),
                      value: isInstallment,
                      onChanged: (v) => setLocal(() => isInstallment = v),
                    ),
                    if (isInstallment) ...[
                      TextField(
                        controller: installmentTitleCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nama Barang / Transaksi Cicilan',
                          hintText: 'Mis. Kulkas / HP / Tiket Pesawat',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [3, 6, 12, 24]
                            .map(
                              (m) => ChoiceChip(
                                label: Text('${m}x'),
                                selected: tenorMonths == m,
                                onSelected: (_) =>
                                    setLocal(() => tenorMonths = m),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: ctx,
                        initialDate: txDateTime,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (pickedDate == null || !ctx.mounted) return;
                      final pickedTime = await showTimePicker(
                        context: ctx,
                        initialTime: TimeOfDay.fromDateTime(txDateTime),
                      );
                      setLocal(() {
                        txDateTime = DateTime(
                          pickedDate.year,
                          pickedDate.month,
                          pickedDate.day,
                          pickedTime?.hour ?? txDateTime.hour,
                          pickedTime?.minute ?? txDateTime.minute,
                        );
                      });
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      'Waktu: ${IdFormatters.dateTimeShort(txDateTime)}',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Catatan / Keterangan',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () async {
                      final amount = IdFormatters.parseDigits(amountCtrl.text);
                      if (amount <= 0) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          const SnackBar(
                            content: Text('Masukkan nominal lebih dari Rp 0'),
                          ),
                        );
                        return;
                      }
                      final finalCategory =
                          (selectedCategory == 'Lainnya' &&
                              customCatCtrl.text.trim().isNotEmpty)
                          ? customCatCtrl.text.trim()
                          : selectedCategory;

                      if (existing == null &&
                          type == 'expense' &&
                          isInstallment) {
                        await repo.createInstallmentPlan(
                          creditWalletId: selectedWalletId,
                          title: installmentTitleCtrl.text.trim().isEmpty
                              ? finalCategory
                              : installmentTitleCtrl.text.trim(),
                          category: finalCategory,
                          principalAmountIdr: amount,
                          totalMonths: tenorMonths,
                          startDate: txDateTime,
                          note: noteCtrl.text,
                        );
                      } else {
                        await repo.saveTransaction(
                          id: existing?.id,
                          type: type,
                          amountIdr: amount,
                          category: finalCategory,
                          walletId: selectedWalletId,
                          transactionDate: txDateTime,
                          note: noteCtrl.text,
                          linkedSourceType: existing?.linkedSourceType,
                          linkedSourceId: existing?.linkedSourceId,
                        );
                      }
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Simpan Transaksi'),
                  ),
                  if (existing != null &&
                      (existing.type == 'expense' ||
                          existing.type == 'income') &&
                      !FinanceRepository.isInternalTransfer(existing)) ...[
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        final cashList = wallets
                            .where(
                              (w) =>
                                  w.walletType != 'credit_card' &&
                                  w.walletType != 'paylater' &&
                                  FinanceRepository.canUseWallet(
                                    w,
                                    profile.role,
                                  ),
                            )
                            .toList();
                        if (existing.type == 'expense') {
                          _showConvertExpenseToTransferDialog(
                            context,
                            repo,
                            existing,
                            cashList,
                          );
                        } else {
                          _showConvertIncomeToTransferDialog(
                            context,
                            repo,
                            existing,
                            cashList,
                          );
                        }
                      },
                      icon: const Icon(Icons.swap_horiz_rounded, size: 18),
                      label: Text(
                        existing.type == 'expense'
                            ? 'Jadikan Tarik Tunai / Pindah Saldo'
                            : 'Jadikan Pindah Saldo (Dari Dompet Lain)',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openWalletMutationsSheet({
    required BuildContext context,
    required FinanceRepository repo,
    required WalletWithBalance wb,
    required List<WalletWithBalance> wallets,
    required List<Wallet> cashWallets,
    required bool canEditWallet,
    required bool isReadOnlyPartnerTab,
    required String profileRole,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => WalletMutationsSheet(
        walletWithBalance: wb,
        repo: repo,
        canEditWallet: canEditWallet,
        canModifyTx: (tx) =>
            !isReadOnlyPartnerTab &&
            tx.authorName.toLowerCase().contains(profileRole.toLowerCase()),
        onEditWallet: () => _showWalletDialog(context, repo, existing: wb),
        onFilterInHistory: () =>
            setState(() => _walletFilter = wb.wallet.id),
        onCreateTransfer: () => _showTransferDialog(
          context,
          repo,
          cashWallets,
          initialFromWalletId: wb.wallet.id,
        ),
        onEditTx: (tx) => _showTransactionSheet(
          context,
          repo,
          wallets.map((e) => e.wallet).toList(),
          existing: tx,
        ),
        onConvertExpenseToTransfer: (tx) => _showConvertExpenseToTransferDialog(
          context,
          repo,
          tx,
          cashWallets,
        ),
        onConvertIncomeToTransfer: (tx) => _showConvertIncomeToTransferDialog(
          context,
          repo,
          tx,
          cashWallets,
        ),
      ),
    );
  }

  Future<void> _showTransferDialog(
    BuildContext context,
    FinanceRepository repo,
    List<Wallet> cashWallets, {
    String? initialFromWalletId,
  }) async {
    if (cashWallets.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Butuh minimal 2 dompet non-kredit untuk pindah saldo.'),
        ),
      );
      return;
    }

    var fromId = initialFromWalletId != null &&
            cashWallets.any((w) => w.id == initialFromWalletId)
        ? initialFromWalletId
        : cashWallets.first.id;
    var toId = cashWallets
        .firstWhere(
          (w) => w.id != fromId,
          orElse: () => cashWallets.last,
        )
        .id;
    final amountCtrl = TextEditingController();
    final noteCtrl = TextEditingController(text: 'Tarik Tunai');
    var txDate = DateTime.now();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Pindah Saldo / Tarik Tunai'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Memindahkan saldo antar dompet (mis. BCA ke Tunai) tanpa menghitungnya sebagai pengeluaran bulanan.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: fromId,
                  decoration: const InputDecoration(
                    labelText: 'Dari Dompet / Rekening',
                    border: OutlineInputBorder(),
                  ),
                  items: cashWallets
                      .map(
                        (w) => DropdownMenuItem(value: w.id, child: Text(w.name)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setLocal(() {
                      fromId = v;
                      if (toId == fromId) {
                        toId = cashWallets
                            .firstWhere((w) => w.id != fromId)
                            .id;
                      }
                    });
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: toId,
                  decoration: const InputDecoration(
                    labelText: 'Ke Dompet Tujuan',
                    border: OutlineInputBorder(),
                  ),
                  items: cashWallets
                      .where((w) => w.id != fromId)
                      .map(
                        (w) => DropdownMenuItem(value: w.id, child: Text(w.name)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => toId = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [IdrCurrencyInputFormatter()],
                  autofocus: true,
                  decoration: const InputDecoration(
                    labelText: 'Nominal (Rp)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Catatan (opsional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: txDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (d != null) {
                      setLocal(() {
                        txDate = DateTime(
                          d.year,
                          d.month,
                          d.day,
                          txDate.hour,
                          txDate.minute,
                        );
                      });
                    }
                  },
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text('Tanggal: ${IdFormatters.dateShort(txDate)}'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                final amt = IdFormatters.parseDigits(amountCtrl.text);
                if (amt <= 0 || fromId == toId) return;
                await repo.createWalletTransfer(
                  fromWalletId: fromId,
                  toWalletId: toId,
                  amountIdr: amt,
                  transactionDate: txDate,
                  note: noteCtrl.text,
                );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    amountCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _showConvertExpenseToTransferDialog(
    BuildContext context,
    FinanceRepository repo,
    FinanceTransaction expenseTx,
    List<Wallet> cashWallets,
  ) async {
    final destinations =
        cashWallets.where((w) => w.id != expenseTx.walletId).toList();
    if (destinations.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tidak ada dompet tujuan lain yang tersedia.'),
        ),
      );
      return;
    }

    var toId = destinations
        .firstWhere(
          (w) =>
              w.walletType == 'cash' ||
              w.name.toLowerCase().contains('tunai'),
          orElse: () => destinations.first,
        )
        .id;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Rekonsiliasi Tarik Tunai'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ubah pengeluaran "${expenseTx.category}" (${IdFormatters.rupiah(expenseTx.amountIdr)}) menjadi Pindah Saldo agar tidak dihitung sebagai pengeluaran, dan saldonya masuk ke dompet tujuan:',
                style: const TextStyle(fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: toId,
                decoration: const InputDecoration(
                  labelText: 'Masuk ke Dompet',
                  border: OutlineInputBorder(),
                ),
                items: destinations
                    .map(
                      (w) => DropdownMenuItem(value: w.id, child: Text(w.name)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setLocal(() => toId = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                await repo.convertExpenseToTransfer(
                  expenseTx: expenseTx,
                  toWalletId: toId,
                );
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Berhasil direkonsiliasi menjadi Pindah Saldo (tidak dihitung sebagai pengeluaran).',
                      ),
                    ),
                  );
                }
              },
              child: const Text('Konversi Sekarang'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showConvertIncomeToTransferDialog(
    BuildContext context,
    FinanceRepository repo,
    FinanceTransaction incomeTx,
    List<Wallet> cashWallets,
  ) async {
    final sources =
        cashWallets.where((w) => w.id != incomeTx.walletId).toList();
    if (sources.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tidak ada dompet asal lain yang tersedia.'),
        ),
      );
      return;
    }

    var fromId = sources
        .firstWhere(
          (w) => w.walletType == 'bank' || w.walletType == 'savings',
          orElse: () => sources.first,
        )
        .id;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Rekonsiliasi Pemasukan -> Pindah Saldo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ubah pemasukan "${incomeTx.category}" (${IdFormatters.rupiah(incomeTx.amountIdr)}) menjadi Pindah Saldo agar saldo dompet ini tetap sama, tidak dihitung sebagai pemasukan, dan memotong dompet asal:',
                style: const TextStyle(fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: fromId,
                decoration: const InputDecoration(
                  labelText: 'Dipotong dari Dompet / Rekening Asal',
                  border: OutlineInputBorder(),
                ),
                items: sources
                    .map(
                      (w) => DropdownMenuItem(value: w.id, child: Text(w.name)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setLocal(() => fromId = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                await repo.convertIncomeToTransfer(
                  incomeTx: incomeTx,
                  fromWalletId: fromId,
                );
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Berhasil direkonsiliasi menjadi Pindah Saldo (tidak dihitung sebagai pemasukan).',
                      ),
                    ),
                  );
                }
              },
              child: const Text('Konversi Sekarang'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: Colors.white12,
          child: Icon(icon, size: 16, color: accent),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AuthorBadge extends StatelessWidget {
  final String authorName;

  const _AuthorBadge({required this.authorName});

  @override
  Widget build(BuildContext context) {
    final isWife = authorName.toLowerCase().contains('istri');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: isWife ? const Color(0xFFFCE7F3) : const Color(0xFFDBEAFE),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        authorName,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: isWife ? const Color(0xFF9D174D) : const Color(0xFF1E40AF),
        ),
      ),
    );
  }
}

class _CategoryBreakdownCard extends StatelessWidget {
  final Map<String, int> byCategory;
  final int totalExpense;
  final VoidCallback onTapOverall;
  final ValueChanged<String> onTapCategory;

  const _CategoryBreakdownCard({
    required this.byCategory,
    required this.totalExpense,
    required this.onTapOverall,
    required this.onTapCategory,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = sorted.take(6).toList();
    final remainingCount = sorted.length - top.length;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: onTapOverall,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Proporsi Pengeluaran',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      'Lihat Detail (${sorted.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 110,
                  height: 110,
                  child: PieChart(
                    PieChartData(
                      centerSpaceRadius: 26,
                      sectionsSpace: 2,
                      pieTouchData: PieTouchData(
                        touchCallback: (event, response) {
                          if (event is! FlTapUpEvent) return;
                          final idx =
                              response?.touchedSection?.touchedSectionIndex;
                          if (idx != null && idx >= 0 && idx < top.length) {
                            onTapCategory(top[idx].key);
                          } else {
                            onTapOverall();
                          }
                        },
                      ),
                      sections: List.generate(top.length, (i) {
                        final entry = top[i];
                        final pct = totalExpense > 0
                            ? (entry.value * 100 / totalExpense)
                            : 0.0;
                        return PieChartSectionData(
                          value: entry.value.toDouble(),
                          color: kExpenseChartPalette[
                              i % kExpenseChartPalette.length],
                          radius: 26,
                          showTitle: pct >= 14,
                          title: '${pct.round()}%',
                          titleStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(top.length, (i) {
                      final entry = top[i];
                      return InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () => onTapCategory(entry.key),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 3,
                            horizontal: 2,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: kExpenseChartPalette[
                                      i % kExpenseChartPalette.length],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  entry.key,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                              Text(
                                IdFormatters.rupiah(entry.value),
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
            if (remainingCount > 0) ...[
              const SizedBox(height: 8),
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: onTapOverall,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '+$remainingCount kategori lainnya — ketuk untuk lihat semua',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
