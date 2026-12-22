import 'dart:async';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../database/app_database.dart';
import '../data/indonesia_cities.dart';
import '../domain/offline_prayer_calculator.dart';
import '../services/prayer_alarm_scheduler.dart';

class PrayerScreen extends ConsumerStatefulWidget {
  final bool isActive;

  const PrayerScreen({super.key, this.isActive = true});

  @override
  ConsumerState<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends ConsumerState<PrayerScreen>
    with WidgetsBindingObserver {
  Timer? _ticker;
  DateTime _now = DateTime.now();
  bool _canFullScreen = true;
  bool _canOverlay = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.isActive) setState(() => _now = DateTime.now());
    });
    _refreshPermissions();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    final fs = await PrayerAlarmScheduler.canUseFullScreenIntent();
    final ov = await PrayerAlarmScheduler.canDrawOverlays();
    if (!mounted) return;
    setState(() {
      _canFullScreen = fs;
      _canOverlay = ov;
    });
  }

  @override
  void didUpdateWidget(covariant PrayerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isActive && widget.isActive) {
      setState(() => _now = DateTime.now());
      _refreshPermissions();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _reschedule() async {
    await PrayerAlarmScheduler.rescheduleAll(
      db: ref.read(appDatabaseProvider),
      prefs: ref.read(sharedPreferencesProvider),
    );
  }

  Future<void> _updateConfig(
    PrayerAlarmConfig cfg, {
    bool? enabled,
    int? offset,
  }) async {
    final db = ref.read(appDatabaseProvider);
    await (db.update(
      db.prayerAlarmConfigs,
    )..where((c) => c.prayerKey.equals(cfg.prayerKey))).write(
      PrayerAlarmConfigsCompanion(
        isEnabled: enabled != null ? Value(enabled) : const Value.absent(),
        offsetMinutes: offset != null ? Value(offset) : const Value.absent(),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
    if (enabled == true) await PrayerAlarmScheduler.requestPermissions();
    await _reschedule();
  }

  Future<void> _useGps() async {
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        _snack('Izin lokasi ditolak.');
        return;
      }
      final pos = await Geolocator.getCurrentPosition();
      final p = ref.read(deviceProfileProvider);
      await ref
          .read(deviceProfileProvider.notifier)
          .updateProfile(
            p.copyWith(
              selectedCityId: 'gps',
              latitude: pos.latitude,
              longitude: pos.longitude,
            ),
          );
      await _reschedule();
      _snack('Lokasi GPS dipakai (offline).');
    } catch (e) {
      _snack('Gagal membaca GPS: $e');
    }
  }

  void _snack(String m) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(deviceProfileProvider);
    final db = ref.watch(appDatabaseProvider);
    final theme = Theme.of(context);

    final today = OfflinePrayerCalculator.timesFor(
      lat: profile.latitude,
      lng: profile.longitude,
      date: _now,
      method: profile.prayerMethod,
      ihtiyathMinutes: profile.ihtiyathMinutes,
    );
    final tomorrow = OfflinePrayerCalculator.timesFor(
      lat: profile.latitude,
      lng: profile.longitude,
      date: _now.add(const Duration(days: 1)),
      method: profile.prayerMethod,
      ihtiyathMinutes: profile.ihtiyathMinutes,
    );
    final upcoming = [...today, ...tomorrow]
        .where((s) => s.key != 'sunrise' && s.time.isAfter(_now))
        .toList();
    final next = upcoming.isNotEmpty ? upcoming.first : null;
    final remain = next?.time.difference(_now);

    String two(int n) => n.toString().padLeft(2, '0');
    final cityName = profile.selectedCityId == 'gps'
        ? 'Lokasi GPS'
        : cityById(profile.selectedCityId).name;

    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Sholat & Alarm')),
      body: StreamBuilder<List<PrayerAlarmConfig>>(
        stream: db.select(db.prayerAlarmConfigs).watch(),
        builder: (context, snap) {
          final cfgs = {
            for (final c in snap.data ?? const <PrayerAlarmConfig>[])
              c.prayerKey: c,
          };
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.tertiary,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${IdFormatters.dateFullWithDay(_now)} • $cityName',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      next == null
                          ? '-'
                          : 'Menuju ${next.label} ${IdFormatters.timeHm(next.time)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (remain != null)
                      Text(
                        '${two(remain.inHours)}:${two(remain.inMinutes % 60)}:${two(remain.inSeconds % 60)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: profile.selectedCityId == 'gps'
                          ? null
                          : profile.selectedCityId,
                      hint: const Text('Lokasi GPS'),
                      decoration: const InputDecoration(
                        labelText: 'Kota (offline)',
                        border: OutlineInputBorder(),
                      ),
                      items: indonesiaCities
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.id,
                              child: Text('${c.name} (${c.zone})'),
                            ),
                          )
                          .toList(),
                      onChanged: (id) async {
                        if (id == null) return;
                        final c = cityById(id);
                        await ref
                            .read(deviceProfileProvider.notifier)
                            .updateProfile(
                              profile.copyWith(
                                selectedCityId: id,
                                latitude: c.lat,
                                longitude: c.lng,
                              ),
                            );
                        await _reschedule();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'Pakai GPS',
                    onPressed: _useGps,
                    icon: const Icon(Icons.my_location),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                isExpanded: true,
                initialValue: profile.prayerMethod,
                decoration: const InputDecoration(
                  labelText: 'Metode Perhitungan',
                  border: OutlineInputBorder(),
                ),
                items: OfflinePrayerCalculator.methodLabels.entries
                    .map(
                      (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                    )
                    .toList(),
                onChanged: (m) async {
                  if (m == null) return;
                  await ref
                      .read(deviceProfileProvider.notifier)
                      .updateProfile(profile.copyWith(prayerMethod: m));
                  await _reschedule();
                },
              ),
              const SizedBox(height: 16),
              if (!_canFullScreen || !_canOverlay) ...[
                Card(
                  elevation: 0,
                  color: theme.colorScheme.errorContainer.withValues(alpha: 0.45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: theme.colorScheme.error.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              size: 18,
                              color: theme.colorScheme.error,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Izin Alarm Layar Penuh Belum Lengkap',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Aktifkan izin di bawah agar alarm langsung memblokir layar penuh (bukan hanya notifikasi).',
                          style: TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 8),
                        if (!_canFullScreen)
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  '• Notifikasi Layar Penuh (Lockscreen)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => PrayerAlarmScheduler
                                    .openFullScreenIntentSettings(),
                                child: const Text('Aktifkan'),
                              ),
                            ],
                          ),
                        if (!_canOverlay)
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  '• Tampil di Atas Aplikasi (Saat Layar Nyala)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () =>
                                    PrayerAlarmScheduler.openOverlaySettings(),
                                child: const Text('Aktifkan'),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                'Alarm per Waktu Sholat',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                'Jika aktif, alarm otomatis mengikuti waktu sholat setiap hari.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              ...today.map((slot) {
                final cfg = cfgs[slot.key];
                final offset = cfg?.offsetMinutes ?? -10;
                const choices = [-30, -20, -15, -10, -5, 0];
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                slot.label,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            Text(
                              IdFormatters.timeHm(slot.time),
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(width: 6),
                            if (cfg != null)
                              Switch(
                                value: cfg.isEnabled,
                                onChanged: (v) => _updateConfig(cfg, enabled: v),
                              ),
                          ],
                        ),
                        if (cfg != null && cfg.isEnabled)
                          Wrap(
                            spacing: 6,
                            children: [
                              for (final c in choices)
                                ChoiceChip(
                                  label: Text(
                                    c == 0 ? 'Saat Adzan' : '${-c} mnt sebelum',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  selected: offset == c,
                                  onSelected: (_) =>
                                      _updateConfig(cfg, offset: c),
                                ),
                            ],
                          ),
                        if (cfg != null && cfg.isEnabled)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'Alarm berbunyi ${IdFormatters.timeHm(OfflinePrayerCalculator.alarmTime(slot.time, offset))} hari ini, dan menyesuaikan tiap hari.',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              }),
              OutlinedButton.icon(
                onPressed: () async {
                  await _refreshPermissions();
                  if (!_canFullScreen && context.mounted) {
                    _snack(
                      'Aktifkan izin "Notifikasi Layar Penuh" agar alarm tampil penuh di lockscreen.',
                    );
                    await PrayerAlarmScheduler.openFullScreenIntentSettings();
                    return;
                  }
                  if (!_canOverlay && context.mounted) {
                    _snack(
                      'Aktifkan "Tampil di Atas Aplikasi" agar alarm muncul penuh saat layar menyala.',
                    );
                    await PrayerAlarmScheduler.openOverlaySettings();
                    return;
                  }
                  await PrayerAlarmScheduler.testNativeAlarmIn5Seconds();
                  _snack(
                    'Alarm layar penuh akan berbunyi 5 detik lagi (coba saat layar terkunci atau menyala).',
                  );
                },
                icon: const Icon(Icons.alarm_on_rounded),
                label: const Text('Tes Alarm Layar Penuh (5 Detik)'),
              ),
            ],
          );
        },
      ),
    );
  }
}
