import 'package:adhan/adhan.dart';

class PrayerSlot {
  final String key; // fajr|sunrise|dhuhr|asr|maghrib|isha
  final String label;
  final DateTime time; // true instant (local DateTime)

  const PrayerSlot(this.key, this.label, this.time);
}

class OfflinePrayerCalculator {
  static const Map<String, String> labels = {
    'fajr': 'Subuh',
    'sunrise': 'Terbit',
    'dhuhr': 'Dzuhur',
    'asr': 'Ashar',
    'maghrib': 'Maghrib',
    'isha': 'Isya',
  };

  static const List<String> keys = [
    'fajr',
    'sunrise',
    'dhuhr',
    'asr',
    'maghrib',
    'isha',
  ];

  static const Map<String, String> methodLabels = {
    'kemenag': 'Kemenag RI (Subuh 20°, Isya 18°)',
    'mwl': 'Muslim World League',
    'umm_al_qura': 'Umm al-Qura (Makkah)',
    'isna': 'ISNA (Amerika Utara)',
  };

  static CalculationParameters parametersFor(
    String method, {
    int ihtiyathMinutes = 2,
  }) {
    switch (method) {
      case 'mwl':
        return CalculationMethod.muslim_world_league.getParameters();
      case 'umm_al_qura':
        return CalculationMethod.umm_al_qura.getParameters();
      case 'isna':
        return CalculationMethod.north_america.getParameters();
      default:
        final p = CalculationParameters(
          fajrAngle: 20.0,
          ishaAngle: 18.0,
          method: CalculationMethod.other,
        );
        p.madhab = Madhab.shafi;
        p.adjustments.fajr = ihtiyathMinutes;
        p.adjustments.dhuhr = ihtiyathMinutes;
        p.adjustments.asr = ihtiyathMinutes;
        p.adjustments.maghrib = ihtiyathMinutes;
        p.adjustments.isha = ihtiyathMinutes;
        p.adjustments.sunrise = -ihtiyathMinutes;
        return p;
    }
  }

  static List<PrayerSlot> timesFor({
    required double lat,
    required double lng,
    required DateTime date,
    String method = 'kemenag',
    int ihtiyathMinutes = 2,
  }) {
    final pt = PrayerTimes(
      Coordinates(lat, lng),
      DateComponents(date.year, date.month, date.day),
      parametersFor(method, ihtiyathMinutes: ihtiyathMinutes),
    );
    DateTime l(DateTime d) => d.toLocal();
    return [
      PrayerSlot('fajr', labels['fajr']!, l(pt.fajr)),
      PrayerSlot('sunrise', labels['sunrise']!, l(pt.sunrise)),
      PrayerSlot('dhuhr', labels['dhuhr']!, l(pt.dhuhr)),
      PrayerSlot('asr', labels['asr']!, l(pt.asr)),
      PrayerSlot('maghrib', labels['maghrib']!, l(pt.maghrib)),
      PrayerSlot('isha', labels['isha']!, l(pt.isha)),
    ];
  }

  /// Alarm instant = adhan time + offsetMinutes (negative = before adhan).
  static DateTime alarmTime(DateTime adhan, int offsetMinutes) =>
      adhan.add(Duration(minutes: offsetMinutes));
}
