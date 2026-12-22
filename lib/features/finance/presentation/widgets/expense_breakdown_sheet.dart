import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../database/app_database.dart';

const List<Color> kExpenseChartPalette = [
  Color(0xFF0F766E),
  Color(0xFF2563EB),
  Color(0xFFD97706),
  Color(0xFFDC2626),
  Color(0xFF7C3AED),
  Color(0xFFDB2777),
  Color(0xFF059669),
  Color(0xFF0284C7),
  Color(0xFFEA580C),
  Color(0xFF4F46E5),
  Color(0xFF65A30D),
  Color(0xFF9333EA),
];

class ExpenseBreakdownSheet extends StatefulWidget {
  final String monthLabel;
  final String authorFilterLabel;
  final Map<String, int> byCategory;
  final int totalExpense;
  final List<FinanceTransaction> expenseTransactions;
  final Map<String, String> walletMap;
  final bool Function(FinanceTransaction tx) canModifyTx;
  final void Function(FinanceTransaction tx)? onEditTx;
  final void Function(String category)? onFilterCategory;
  final String? initialCategory;

  const ExpenseBreakdownSheet({
    super.key,
    required this.monthLabel,
    required this.authorFilterLabel,
    required this.byCategory,
    required this.totalExpense,
    required this.expenseTransactions,
    required this.walletMap,
    required this.canModifyTx,
    this.onEditTx,
    this.onFilterCategory,
    this.initialCategory,
  });

  @override
  State<ExpenseBreakdownSheet> createState() => _ExpenseBreakdownSheetState();
}

class _ExpenseBreakdownSheetState extends State<ExpenseBreakdownSheet> {
  String? _expandedCategory;

  @override
  void initState() {
    super.initState();
    _expandedCategory = widget.initialCategory;
  }

  String _formatPercent(int amount, int total) {
    if (total <= 0) return '0,0%';
    final pct = amount * 100 / total;
    return '${pct.toStringAsFixed(1).replaceAll('.', ',')}%';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = widget.byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final txByCategory = <String, List<FinanceTransaction>>{};
    for (final tx in widget.expenseTransactions) {
      txByCategory.putIfAbsent(tx.category, () => []).add(tx);
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.80,
      minChildSize: 0.45,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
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
                          'Detail Proporsi Pengeluaran',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${widget.monthLabel} • ${widget.authorFilterLabel}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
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
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                children: [
                  // Overall summary banner
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Pengeluaran',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                IdFormatters.rupiah(widget.totalExpense),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFFB91C1C),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${sorted.length} kategori',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              '${widget.expenseTransactions.length} transaksi',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Interactive overall pie chart
                  if (sorted.isNotEmpty) ...[
                    SizedBox(
                      height: 170,
                      child: PieChart(
                        PieChartData(
                          centerSpaceRadius: 38,
                          sectionsSpace: 2,
                          pieTouchData: PieTouchData(
                            touchCallback: (event, response) {
                              if (event is! FlTapUpEvent) return;
                              final idx =
                                  response?.touchedSection?.touchedSectionIndex;
                              if (idx == null ||
                                  idx < 0 ||
                                  idx >= sorted.length) {
                                return;
                              }
                              final tappedCat = sorted[idx].key;
                              setState(() {
                                _expandedCategory =
                                    _expandedCategory == tappedCat
                                        ? null
                                        : tappedCat;
                              });
                            },
                          ),
                          sections: List.generate(sorted.length, (i) {
                            final entry = sorted[i];
                            final isSelected = _expandedCategory == entry.key;
                            final pct = widget.totalExpense > 0
                                ? (entry.value * 100 / widget.totalExpense)
                                : 0.0;
                            return PieChartSectionData(
                              value: entry.value.toDouble(),
                              color: kExpenseChartPalette[
                                  i % kExpenseChartPalette.length],
                              radius: isSelected ? 40 : 32,
                              showTitle: pct >= 8,
                              title: '${pct.round()}%',
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Center(
                      child: Text(
                        'Ketuk bagian grafik atau kategori di bawah untuk melihat transaksi',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Full list of all categories
                  ...List.generate(sorted.length, (i) {
                    final entry = sorted[i];
                    final category = entry.key;
                    final amount = entry.value;
                    final color = kExpenseChartPalette[
                        i % kExpenseChartPalette.length];
                    final ratio = widget.totalExpense > 0
                        ? (amount / widget.totalExpense).clamp(0.0, 1.0)
                        : 0.0;
                    final pctText = _formatPercent(amount, widget.totalExpense);
                    final catTxs = txByCategory[category] ?? const [];
                    final isExpanded = _expandedCategory == category;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: isExpanded
                              ? color
                              : theme.colorScheme.outlineVariant,
                          width: isExpanded ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              setState(() {
                                _expandedCategory =
                                    isExpanded ? null : category;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 12,
                                        height: 12,
                                        decoration: BoxDecoration(
                                          color: color,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          category,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        pctText,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13,
                                          color: color,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Icon(
                                        isExpanded
                                            ? Icons.expand_less
                                            : Icons.expand_more,
                                        size: 20,
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${catTxs.length} transaksi',
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: theme
                                              .colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                      Text(
                                        IdFormatters.rupiah(amount),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: ratio,
                                      minHeight: 6,
                                      backgroundColor: theme
                                          .colorScheme.surfaceContainerHighest,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(color),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (isExpanded) ...[
                            const Divider(height: 1),
                            if (widget.onFilterCategory != null)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  12,
                                  6,
                                  12,
                                  2,
                                ),
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                      widget.onFilterCategory!(category);
                                    },
                                    icon: const Icon(
                                      Icons.filter_list,
                                      size: 16,
                                    ),
                                    label: const Text('Filter di Riwayat'),
                                    style: TextButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                    ),
                                  ),
                                ),
                              ),
                            if (catTxs.isEmpty)
                              const Padding(
                                padding: EdgeInsets.all(12),
                                child: Text(
                                  'Tidak ada rincian transaksi.',
                                  style: TextStyle(fontSize: 12),
                                ),
                              )
                            else
                              ...catTxs.map((tx) {
                                final canEdit = widget.canModifyTx(tx) &&
                                    widget.onEditTx != null;
                                final walletName =
                                    widget.walletMap[tx.walletId] ??
                                        'Dompet Rumah';
                                final dt = DateTime.fromMillisecondsSinceEpoch(
                                  tx.transactionDate,
                                );
                                return ListTile(
                                  dense: true,
                                  onTap: canEdit
                                      ? () {
                                          Navigator.of(context).pop();
                                          widget.onEditTx!(tx);
                                        }
                                      : null,
                                  title: Text(
                                    tx.note.isNotEmpty
                                        ? tx.note
                                        : tx.category,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${IdFormatters.dateShort(dt)} • $walletName • ${tx.authorName}',
                                    style: const TextStyle(fontSize: 11.5),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        IdFormatters.rupiah(tx.amountIdr),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.5,
                                          color: Color(0xFFB91C1C),
                                        ),
                                      ),
                                      if (canEdit) ...[
                                        const SizedBox(width: 4),
                                        Icon(
                                          Icons.chevron_right,
                                          size: 16,
                                          color: theme
                                              .colorScheme.onSurfaceVariant,
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              }),
                          ],
                        ],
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
  }
}
