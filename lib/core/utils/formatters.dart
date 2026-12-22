import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class IdrCurrencyInputFormatter extends TextInputFormatter {
  static final NumberFormat _idrNumber = NumberFormat.decimalPattern('id_ID');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }
    final parsed = int.tryParse(digits) ?? 0;
    final formatted = _idrNumber.format(parsed);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class IdFormatters {
  static final NumberFormat _idrNumber = NumberFormat.decimalPattern('id_ID');
  static final NumberFormat _decimalOne = NumberFormat('#,##0.0', 'id_ID');
  static final NumberFormat _decimalTwo = NumberFormat('#,##0.##', 'id_ID');

  static String digitsOnlyFormatted(int amount) {
    if (amount <= 0) return '';
    return _idrNumber.format(amount);
  }

  static String rupiah(int amount, {bool showSign = false}) {
    final absFormatted = 'Rp ${_idrNumber.format(amount.abs())}';
    if (amount < 0) return '-$absFormatted';
    if (showSign && amount > 0) return '+$absFormatted';
    return absFormatted;
  }

  static int parseDigits(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return 0;
    return int.tryParse(digits) ?? 0;
  }

  static double parseDecimal(String raw) {
    final s = raw.trim().replaceAll(' ', '');
    if (s.isEmpty) return 0;

    final hasDot = s.contains('.');
    final hasComma = s.contains(',');

    String normalized;
    if (hasDot && hasComma) {
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) {
        // Indonesian format: 1.250,50
        normalized = s.replaceAll('.', '').replaceAll(',', '.');
      } else {
        // US format: 1,250.50
        normalized = s.replaceAll(',', '');
      }
    } else if (hasComma) {
      // Comma decimal: 4,25
      final commaCount = ','.allMatches(s).length;
      normalized = commaCount > 1
          ? s.replaceAll(',', '')
          : s.replaceAll(',', '.');
    } else if (hasDot) {
      // Dot decimal (e.g. 4.25, 0.50) vs multiple thousand dots (1.250.000)
      final dotCount = '.'.allMatches(s).length;
      normalized = dotCount > 1 ? s.replaceAll('.', '') : s;
    } else {
      normalized = s;
    }

    return double.tryParse(normalized) ?? 0;
  }

  static String km(int odometerKm) => '${_idrNumber.format(odometerKm)} km';

  static String kmPerLitre(double value) => '${_decimalOne.format(value)} km/L';

  static String litres(double value) => '${_decimalTwo.format(value)} L';

  static const List<String> _monthsShort = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static const List<String> _monthsFull = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const List<String> _daysFull = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  static String dateShort(DateTime dt) {
    final local = dt.toLocal();
    return '${local.day} ${_monthsShort[local.month - 1]} ${local.year}';
  }

  static String dateTimeShort(DateTime dt) {
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '${dateShort(local)}, $hh:$mm';
  }

  static String dateFullWithDay(DateTime dt) {
    final local = dt.toLocal();
    final dayName = _daysFull[local.weekday - 1];
    return '$dayName, ${local.day} ${_monthsFull[local.month - 1]} ${local.year}';
  }

  static String monthYear(DateTime dt) {
    final local = dt.toLocal();
    return '${_monthsFull[local.month - 1]} ${local.year}';
  }

  static String timeHm(DateTime dt) {
    final local = dt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }
}
