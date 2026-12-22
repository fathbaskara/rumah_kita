import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_kita/database/app_database.dart';
import 'package:rumah_kita/features/finance/presentation/widgets/expense_breakdown_sheet.dart';

void main() {
  testWidgets(
    'ExpenseBreakdownSheet renders all >6 categories and expands transaction drill-down',
    (tester) async {
      final nowMs = DateTime(2026, 12, 20, 10).millisecondsSinceEpoch;
      FinanceTransaction makeTx(
        String id,
        String cat,
        int amount,
        String note,
      ) =>
          FinanceTransaction(
            id: id,
            type: 'expense',
            amountIdr: amount,
            category: cat,
            walletId: 'wallet-1',
            note: note,
            transactionDate: nowMs,
            authorId: 'dev-1',
            authorName: 'Suami',
            hlc: '1',
            createdAt: nowMs,
            updatedAt: nowMs,
            isDeleted: false,
          );

      final byCategory = <String, int>{
        'Makan': 300000,
        'BBM': 200000,
        'Listrik': 150000,
        'Internet': 100000,
        'Belanja': 90000,
        'Kesehatan': 80000,
        'Parkir': 50000,
        'Sedekah': 30000,
      };
      final txs = [
        makeTx('1', 'Makan', 300000, 'Belanja dapur'),
        makeTx('2', 'BBM', 200000, 'Pertamax'),
        makeTx('3', 'Listrik', 150000, 'Token PLN'),
        makeTx('4', 'Internet', 100000, 'WiFi rumah'),
        makeTx('5', 'Belanja', 90000, 'Sabun & tisu'),
        makeTx('6', 'Kesehatan', 80000, 'Vitamin'),
        makeTx('7', 'Parkir', 50000, 'Parkir mall'),
        makeTx('8', 'Sedekah', 30000, 'Infaq Jumat'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ExpenseBreakdownSheet(
              monthLabel: 'Desember 2026',
              authorFilterLabel: 'Gabungan',
              byCategory: byCategory,
              totalExpense: 1000000,
              expenseTransactions: txs,
              walletMap: const {'wallet-1': 'Dompet Tunai'},
              canModifyTx: (_) => true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Detail Proporsi Pengeluaran'), findsOneWidget);
      expect(find.text('8 kategori'), findsOneWidget);
      expect(find.text('8 transaksi'), findsOneWidget);
      expect(find.text('Rp 1.000.000'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Sedekah'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Parkir'), findsOneWidget);
      expect(find.text('Sedekah'), findsOneWidget);

      await tester.tap(find.text('Sedekah'));
      await tester.pumpAndSettle();
      expect(find.text('Infaq Jumat'), findsOneWidget);
    },
  );
}
