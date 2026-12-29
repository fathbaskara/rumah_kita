import 'package:flutter/material.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../database/app_database.dart';
import '../../data/finance_repository.dart';

class WalletMutationEntry {
  final FinanceTransaction tx;
  final int deltaIdr;
  final int runningBalanceIdr;

  const WalletMutationEntry({
    required this.tx,
    required this.deltaIdr,
    required this.runningBalanceIdr,
  });
}

List<WalletMutationEntry> computeWalletRunningBalances({
  required int initialBalanceIdr,
  required List<FinanceTransaction> chronologicalTxs,
}) {
  var running = initialBalanceIdr;
  final entries = <WalletMutationEntry>[];
  for (final tx in chronologicalTxs) {
    final delta = tx.type == 'income' ? tx.amountIdr : -tx.amountIdr;
    running += delta;
    entries.add(
      WalletMutationEntry(
        tx: tx,
        deltaIdr: delta,
        runningBalanceIdr: running,
      ),
    );
  }
  return entries.reversed.toList();
}

class WalletMutationsSheet extends StatelessWidget {
  final WalletWithBalance walletWithBalance;
  final FinanceRepository repo;
  final bool canEditWallet;
  final bool Function(FinanceTransaction tx) canModifyTx;
  final VoidCallback onEditWallet;
  final VoidCallback onFilterInHistory;
  final VoidCallback onCreateTransfer;
  final void Function(FinanceTransaction tx) onEditTx;
  final void Function(FinanceTransaction tx) onConvertExpenseToTransfer;
  final void Function(FinanceTransaction tx) onConvertIncomeToTransfer;

  const WalletMutationsSheet({
    super.key,
    required this.walletWithBalance,
    required this.repo,
    required this.canEditWallet,
    required this.canModifyTx,
    required this.onEditWallet,
    required this.onFilterInHistory,
    required this.onCreateTransfer,
    required this.onEditTx,
    required this.onConvertExpenseToTransfer,
    required this.onConvertIncomeToTransfer,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wallet = walletWithBalance.wallet;

    return DraggableScrollableSheet(
      initialChildSize: 0.82,
      minChildSize: 0.45,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return StreamBuilder<List<FinanceTransaction>>(
          stream: repo.watchWalletMutations(wallet.id),
          builder: (context, snap) {
            final chronological = snap.data ?? const <FinanceTransaction>[];
            final entries = computeWalletRunningBalances(
              initialBalanceIdr: wallet.initialBalanceIdr,
              chronologicalTxs: chronological,
            );

            var totalIn = 0;
            var totalOut = 0;
            for (final tx in chronological) {
              if (tx.type == 'income') {
                totalIn += tx.amountIdr;
              } else {
                totalOut += tx.amountIdr;
              }
            }
            final liveBalance =
                entries.isNotEmpty
                    ? entries.first.runningBalanceIdr
                    : wallet.initialBalanceIdr;

            return Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 8, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mutasi: ${wallet.name}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'Pemilik: ${wallet.ownerRole} • ${entries.length} mutasi tercatat',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (canEditWallet)
                        IconButton(
                          tooltip: 'Edit Pengaturan Dompet',
                          onPressed: () {
                            Navigator.of(context).pop();
                            onEditWallet();
                          },
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      IconButton(
                        tooltip: 'Tutup',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                    children: [
                      // Balance & Totals Summary Card
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      walletWithBalance.isCreditAccount
                                          ? 'Tagihan / Terpakai'
                                          : 'Saldo App Saat Ini',
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                    Text(
                                      IdFormatters.rupiah(
                                        walletWithBalance.isCreditAccount
                                            ? walletWithBalance.usedCreditIdr
                                            : liveBalance,
                                      ),
                                      style: theme.textTheme.titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: theme.colorScheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      'Saldo Awal',
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: theme
                                                .colorScheme
                                                .onSurfaceVariant,
                                          ),
                                    ),
                                    Text(
                                      IdFormatters.rupiah(
                                        wallet.initialBalanceIdr,
                                      ),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Divider(height: 18),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Masuk: ${IdFormatters.rupiah(totalIn, showSign: true)}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF15803D),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    'Keluar: ${IdFormatters.rupiah(-totalOut, showSign: true)}',
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFB91C1C),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                onFilterInHistory();
                              },
                              icon: const Icon(Icons.filter_list, size: 17),
                              label: const Text('Filter di Riwayat'),
                            ),
                          ),
                          if (canEditWallet &&
                              !walletWithBalance.isCreditAccount) ...[
                            const SizedBox(width: 8),
                            Expanded(
                              child: FilledButton.tonalIcon(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  onCreateTransfer();
                                },
                                icon: const Icon(
                                  Icons.swap_horiz_rounded,
                                  size: 18,
                                ),
                                label: const Text('Pindah Saldo'),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (entries.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(
                            child: Text(
                              'Belum ada mutasi pada dompet ini.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        )
                      else
                        ...entries.map((entry) {
                          final tx = entry.tx;
                          final isIncome = tx.type == 'income';
                          final isTransfer =
                              tx.linkedSourceType == 'wallet_transfer_out' ||
                              tx.linkedSourceType == 'wallet_transfer_in';
                          final canEdit = canModifyTx(tx);
                          final dt = DateTime.fromMillisecondsSinceEpoch(
                            tx.transactionDate,
                          );
                          final canConvertExpense =
                              canEdit && !isIncome && !isTransfer;
                          final canConvertIncome =
                              canEdit && isIncome && !isTransfer;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(
                                color: theme.colorScheme.outlineVariant,
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                12,
                                10,
                                12,
                                10,
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: canEdit
                                    ? () {
                                        Navigator.of(context).pop();
                                        onEditTx(tx);
                                      }
                                    : null,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 16,
                                          backgroundColor: isTransfer
                                              ? theme
                                                    .colorScheme
                                                    .primaryContainer
                                              : (isIncome
                                                    ? const Color(0xFFDCFCE7)
                                                    : const Color(0xFFFEE2E2)),
                                          child: Icon(
                                            isTransfer
                                                ? Icons.swap_horiz_rounded
                                                : (isIncome
                                                      ? Icons.south_west_rounded
                                                      : Icons
                                                            .north_east_rounded),
                                            size: 16,
                                            color: isTransfer
                                                ? theme.colorScheme.primary
                                                : (isIncome
                                                      ? const Color(0xFF15803D)
                                                      : const Color(
                                                          0xFFB91C1C,
                                                        )),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                tx.category,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 13.5,
                                                ),
                                              ),
                                              if (tx.note.isNotEmpty)
                                                Text(
                                                  tx.note,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              const SizedBox(height: 2),
                                              Text(
                                                '${IdFormatters.dateTimeShort(dt)} • ${tx.authorName}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: theme
                                                      .colorScheme
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              IdFormatters.rupiah(
                                                entry.deltaIdr,
                                                showSign: true,
                                              ),
                                              style: TextStyle(
                                                fontWeight: FontWeight.w800,
                                                fontSize: 13,
                                                color: isTransfer
                                                    ? theme.colorScheme.primary
                                                    : (isIncome
                                                          ? const Color(
                                                              0xFF15803D,
                                                            )
                                                          : const Color(
                                                              0xFFB91C1C,
                                                            )),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'Saldo: ${IdFormatters.rupiah(entry.runningBalanceIdr)}',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    if (canConvertExpense ||
                                        canConvertIncome) ...[
                                      const SizedBox(height: 4),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton.icon(
                                          style: TextButton.styleFrom(
                                            visualDensity:
                                                VisualDensity.compact,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                          ),
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            if (canConvertExpense) {
                                              onConvertExpenseToTransfer(tx);
                                            } else {
                                              onConvertIncomeToTransfer(tx);
                                            }
                                          },
                                          icon: const Icon(
                                            Icons.swap_horiz_rounded,
                                            size: 15,
                                          ),
                                          label: Text(
                                            canConvertExpense
                                                ? 'Jadikan Tarik Tunai / Pindah Saldo'
                                                : 'Jadikan Pindah Saldo (Dari Dompet Lain)',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
