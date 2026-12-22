import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../database/app_database.dart';
import '../../finance/data/finance_repository.dart';
import '../data/vehicle_repository.dart';
import '../domain/vehicle_calculator_service.dart';
import '../services/vehicle_trip_recorder.dart';
import 'widgets/trip_route_painter.dart';
import 'widgets/vehicle_2d_illustration.dart';

class VehiclesScreen extends ConsumerStatefulWidget {
  const VehiclesScreen({super.key});

  @override
  ConsumerState<VehiclesScreen> createState() => _VehiclesScreenState();
}

class _VehiclesScreenState extends ConsumerState<VehiclesScreen> {
  String? _selectedVehicleId;
  String? _selectedPointFilter; // e.g. 'front_tire', 'oil', 'other', etc.

  @override
  Widget build(BuildContext context) {
    final vehicleRepo = ref.watch(vehicleRepositoryProvider);
    final financeRepo = ref.watch(financeRepositoryProvider);
    final theme = Theme.of(context);

    return StreamBuilder<List<Wallet>>(
      stream: financeRepo.watchActiveWallets(),
      builder: (context, walletSnap) {
        final allWallets = walletSnap.data ?? const <Wallet>[];
        final activeRole = ref.watch(deviceProfileProvider).role;
        final wallets = allWallets
            .where((w) => FinanceRepository.canUseWallet(w, activeRole))
            .toList();

        return StreamBuilder<List<Vehicle>>(
          stream: vehicleRepo.watchActiveVehicles(),
          builder: (context, vehSnap) {
            final vehicles = vehSnap.data ?? const <Vehicle>[];
            Vehicle? activeVehicle;
            if (vehicles.isNotEmpty) {
              activeVehicle = vehicles.firstWhere(
                (v) => v.id == _selectedVehicleId,
                orElse: () => vehicles.first,
              );
            }

            return Scaffold(
              appBar: AppBar(
                title: const Text('Kendaraan, BBM & Pajak'),
                actions: [
                  if (activeVehicle != null)
                    IconButton(
                      tooltip: 'Edit Kendaraan',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _showVehicleForm(
                        context,
                        vehicleRepo,
                        existing: activeVehicle,
                      ),
                    ),
                  IconButton(
                    tooltip: 'Tambah Motor / Mobil',
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => _showVehicleForm(context, vehicleRepo),
                  ),
                ],
              ),
              body: vehicles.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.two_wheeler_rounded,
                              size: 58,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Belum Ada Motor atau Mobil',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Tambahkan motor atau mobil untuk memantau titik servis pada ilustrasi 2D, menghitung konsumsi BBM (km/Liter) yang terhubung ke Pengeluaran, serta pengingat Pajak STNK.',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: () =>
                                  _showVehicleForm(context, vehicleRepo),
                              icon: const Icon(Icons.add),
                              label: const Text('Tambah Kendaraan Pertama'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : StreamBuilder<List<VehicleTrip>>(
                      stream: vehicleRepo.watchTripsForVehicle(
                        activeVehicle!.id,
                      ),
                      builder: (context, tripSnap) {
                        final trips = tripSnap.data ?? const <VehicleTrip>[];
                        final recorderState = ref.watch(
                          vehicleTripRecorderProvider,
                        );
                        return StreamBuilder<List<VehicleLog>>(
                      stream: vehicleRepo.watchLogsForVehicle(
                        activeVehicle!.id,
                      ),
                      builder: (context, logSnap) {
                        final logs = logSnap.data ?? const <VehicleLog>[];
                        final pointStatuses =
                            VehicleCalculatorService.evaluate2DPointStatuses(
                              vehicle: activeVehicle!,
                              activeLogs: logs,
                              activeTrips: trips,
                            );
                        final oilHours =
                            VehicleCalculatorService.computeOilEngineHours(
                              vehicle: activeVehicle,
                              activeLogs: logs,
                              activeTrips: trips,
                            );
                        final fuelStats =
                            VehicleCalculatorService.computeFuelStats(
                              logs,
                              initialOdometerKm:
                                  activeVehicle.initialOdometerKm,
                            );
                        final liveFuelKml =
                            VehicleCalculatorService.recalculateFuelAndOdometer(
                              vehicle: activeVehicle,
                              activeLogs: logs,
                            ).kmPerLitreByLogId;
                        final fuelLogsOnly = logs
                            .where((l) => l.logType == 'fuel')
                            .toList();
                        final schedules =
                            VehicleCalculatorService.buildUpcomingSchedules(
                              vehicle: activeVehicle,
                              activeLogs: logs,
                            );
                        final totalSpentVehicle = logs.fold<int>(
                          0,
                          (sum, l) => sum + l.totalCostIdr,
                        );

                        final filteredLogs = _selectedPointFilter == null
                            ? logs
                            : logs
                                  .where(
                                    (l) =>
                                        l.componentPoint ==
                                        _selectedPointFilter,
                                  )
                                  .toList();

                        final selectedPointSnap = _selectedPointFilter != null
                            ? pointStatuses[_selectedPointFilter!]
                            : null;
                        final otherSnap = pointStatuses['other'];

                        return ListView(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                          children: [
                            // Vehicle switcher pills
                            SizedBox(
                              height: 42,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: vehicles.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: 8),
                                itemBuilder: (context, idx) {
                                  final v = vehicles[idx];
                                  final selected = v.id == activeVehicle!.id;
                                  return ChoiceChip(
                                    avatar: Icon(
                                      v.vehicleType == 'bike'
                                          ? Icons.two_wheeler
                                          : Icons.directions_car,
                                      size: 18,
                                    ),
                                    label: Text('${v.name} (${v.plateNumber})'),
                                    selected: selected,
                                    onSelected: (_) {
                                      setState(() {
                                        _selectedVehicleId = v.id;
                                        _selectedPointFilter = null;
                                      });
                                    },
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Live Strava-style Trip Recorder Panel
                            _TripRecorderCard(
                              vehicle: activeVehicle,
                              state: recorderState,
                              onStart: () async {
                                final ok = await ref
                                    .read(vehicleTripRecorderProvider.notifier)
                                    .startRecording(
                                      vehicleId: activeVehicle!.id,
                                      vehicleName: activeVehicle.name,
                                      currentOdometerKm:
                                          activeVehicle.currentOdometerKm,
                                    );
                                if (!ok && context.mounted) {
                                  final err = ref
                                      .read(vehicleTripRecorderProvider)
                                      .errorMessage;
                                  if (err != null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(err)),
                                    );
                                  }
                                }
                              },
                              onStop: () async {
                                final finished = ref
                                    .read(vehicleTripRecorderProvider.notifier)
                                    .stopRecording();
                                if (finished.vehicleId != null &&
                                    finished.startedAt != null) {
                                  await vehicleRepo.saveVehicleTrip(
                                    vehicleId: finished.vehicleId!,
                                    startTime: finished.startedAt!,
                                    endTime: DateTime.now(),
                                    durationSeconds: finished.durationSeconds,
                                    movingSeconds: finished.movingSeconds,
                                    idleSeconds: finished.idleSeconds,
                                    distanceKm: finished.distanceKm,
                                    avgSpeedKmh: finished.avgSpeedKmh,
                                    maxSpeedKmh: finished.maxSpeedKmh,
                                    odometerStartKm: finished.startOdometerKm,
                                    routePointsJson: TrailPoint.encodeList(
                                      finished.points,
                                    ),
                                    engineWearFactor: finished.engineWearFactor,
                                  );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Perjalanan disimpan: ${finished.distanceKm.toStringAsFixed(2)} km • ${(finished.durationSeconds / 60).toStringAsFixed(1)} menit',
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                            const SizedBox(height: 10),

                            // Oil Engine Hours & Traffic Wear Card
                            _OilEngineHoursCard(stats: oilHours),
                            const SizedBox(height: 12),

                            // Odometer & km/L Metrics Strip
                            Card(
                              elevation: 0,
                              color: theme.colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.55),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _MetricTile(
                                            label: 'Odometer Saat Ini',
                                            value: IdFormatters.km(
                                              activeVehicle.currentOdometerKm,
                                            ),
                                            icon: Icons.speed_rounded,
                                          ),
                                        ),
                                        Expanded(
                                          child: _MetricTile(
                                            label: 'Konsumsi BBM Terakhir',
                                            value:
                                                fuelStats.latestKmPerLitre !=
                                                    null
                                                ? IdFormatters.kmPerLitre(
                                                    fuelStats.latestKmPerLitre!,
                                                  )
                                                : 'Isi >= 2x BBM',
                                            icon: Icons.local_gas_station,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 18),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _MetricTile(
                                            label: 'Rata-Rata BBM',
                                            value:
                                                fuelStats.averageKmPerLitre !=
                                                    null
                                                ? '${IdFormatters.kmPerLitre(fuelStats.averageKmPerLitre!)}${fuelStats.averageCostPerKmIdr != null ? ' (${IdFormatters.rupiah(fuelStats.averageCostPerKmIdr!.round())}/km)' : ''}'
                                                : '-',
                                            icon: Icons.analytics_outlined,
                                          ),
                                        ),
                                        Expanded(
                                          child: _MetricTile(
                                            label:
                                                'Total Biaya -> Pengeluaran',
                                            value: IdFormatters.rupiah(
                                              totalSpentVehicle,
                                            ),
                                            icon:
                                                Icons.account_balance_wallet_outlined,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Component Status Icon Grid
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Status Komponen (${activeVehicle.vehicleType == 'bike' ? 'Motor' : 'Mobil'})',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const Text(
                                  'Ketuk ikon untuk detail',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Vehicle2DIllustration(
                              vehicleType: activeVehicle.vehicleType,
                              pointStatuses: pointStatuses,
                              selectedPointKey: _selectedPointFilter,
                              onSelectPoint: (pt) {
                                setState(() => _selectedPointFilter = pt);
                              },
                            ),

                            // Focused Point Detail Card when user taps a 2D pin or 'other'
                            if (selectedPointSnap != null) ...[
                              const SizedBox(height: 10),
                              _SelectedPointDetailCard(
                                snapshot: selectedPointSnap,
                                onAddService: () => _showMaintenanceSheet(
                                  context,
                                  vehicleRepo,
                                  activeVehicle!,
                                  wallets,
                                  initialPointKey: selectedPointSnap.meta.key,
                                ),
                              ),
                            ],

                            const SizedBox(height: 14),
                            // 3 Main Action Buttons: Isi BBM, Servis Titik, Pajak
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton.tonalIcon(
                                    onPressed: () => _showFuelSheet(
                                      context,
                                      vehicleRepo,
                                      activeVehicle!,
                                      wallets,
                                      fuelLogs: fuelLogsOnly,
                                    ),
                                    icon: const Icon(
                                      Icons.local_gas_station,
                                      size: 18,
                                    ),
                                    label: const Text('Isi BBM'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FilledButton.icon(
                                    onPressed: () => _showMaintenanceSheet(
                                      context,
                                      vehicleRepo,
                                      activeVehicle!,
                                      wallets,
                                      initialPointKey:
                                          _selectedPointFilter ?? 'oil',
                                    ),
                                    icon: const Icon(Icons.build, size: 17),
                                    label: const Text('Servis'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () => _showTaxSheet(
                                      context,
                                      vehicleRepo,
                                      activeVehicle!,
                                      wallets,
                                    ),
                                    icon: const Icon(
                                      Icons.receipt_long,
                                      size: 17,
                                    ),
                                    label: const Text('Pajak'),
                                  ),
                                ),
                              ],
                            ),

                            // Upcoming Tax & Next Maintenance Schedules
                            const SizedBox(height: 18),
                            Text(
                              'Jadwal Berikutnya & Pajak Mendatang (${schedules.length})',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (schedules.isEmpty)
                              Card(
                                elevation: 0,
                                color: theme.colorScheme.surfaceContainerLow,
                                child: const Padding(
                                  padding: EdgeInsets.all(14),
                                  child: Text(
                                    'Belum ada jadwal pajak atau servis berikutnya. Saat mencatat servis/pajak, isi target KM atau tanggal jadwal berikutnya.',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              )
                            else
                              ...schedules.map(
                                (s) => _ScheduleAlertTile(schedule: s),
                              ),

                            // Fuel Efficiency Trend Chart
                            if (fuelStats.trendPoints.length >= 2) ...[
                              const SizedBox(height: 16),
                              _FuelTrendChartCard(
                                points: fuelStats.trendPoints,
                              ),
                            ],

                            // Recorded GPS Trails (Strava-style Offline)
                            if (trips.isNotEmpty) ...[
                              const SizedBox(height: 18),
                              Text(
                                'Riwayat Perjalanan / Trail GPS (${trips.length})',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...trips.take(5).map((trip) {
                                final pts = TrailPoint.decodeList(
                                  trip.routePointsJson,
                                );
                                final mins = (trip.durationSeconds / 60.0);
                                final idlePct = trip.durationSeconds > 0
                                    ? ((trip.idleSeconds /
                                                  trip.durationSeconds) *
                                              100)
                                          .round()
                                    : 0;
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    side: BorderSide(
                                      color: theme.colorScheme.outlineVariant,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                '${trip.distanceKm.toStringAsFixed(2)} km • ${mins.toStringAsFixed(0)} mnt ($idlePct% macet)',
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 13.5,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.delete_outline,
                                                size: 18,
                                              ),
                                              visualDensity:
                                                  VisualDensity.compact,
                                              onPressed: () => vehicleRepo
                                                  .softDeleteVehicleTrip(
                                                    trip.id,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        Text(
                                          '${IdFormatters.dateTimeShort(DateTime.fromMillisecondsSinceEpoch(trip.startTime))} • Rata-rata ${trip.avgSpeedKmh.toStringAsFixed(1)} km/j • Beban mesin ${trip.engineWearFactor.toStringAsFixed(2)}x',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        if (pts.length >= 2) ...[
                                          const SizedBox(height: 8),
                                          TripRouteCanvas(
                                            points: pts,
                                            height: 96,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ],

                            // Vehicle Log History
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _selectedPointFilter == null
                                      ? 'Riwayat Servis, BBM & Pajak (${filteredLogs.length})'
                                      : 'Riwayat Filter: ${VehicleCalculatorService.metaForKey(_selectedPointFilter!).shortLabel} (${filteredLogs.length})',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                if (_selectedPointFilter != null)
                                  TextButton(
                                    onPressed: () => setState(
                                      () => _selectedPointFilter = null,
                                    ),
                                    child: const Text('Tampilkan Semua'),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            if (filteredLogs.isEmpty)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Text(
                                  'Belum ada catatan pada filter ini.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.grey),
                                ),
                              )
                            else
                              ...filteredLogs.map((log) {
                                final meta =
                                    VehicleCalculatorService.metaForKey(
                                      log.componentPoint,
                                    );
                                final title =
                                    (log.componentPoint == 'other' &&
                                        log.customCategoryLabel != null &&
                                        log.customCategoryLabel!.isNotEmpty)
                                    ? 'Lainnya: ${log.customCategoryLabel}'
                                    : meta.fullLabel;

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
                                    onTap: log.logType == 'fuel'
                                        ? () => _showFuelSheet(
                                            context,
                                            vehicleRepo,
                                            activeVehicle!,
                                            wallets,
                                            fuelLogs: fuelLogsOnly,
                                            existing: log,
                                          )
                                        : (log.logType == 'maintenance'
                                              ? () => _showMaintenanceSheet(
                                                  context,
                                                  vehicleRepo,
                                                  activeVehicle!,
                                                  wallets,
                                                  initialPointKey:
                                                      log.componentPoint,
                                                  existing: log,
                                                )
                                              : null),
                                    leading: CircleAvatar(
                                      backgroundColor:
                                          theme.colorScheme.secondaryContainer,
                                      child: Icon(
                                        log.logType == 'fuel'
                                            ? Icons.local_gas_station
                                            : (log.logType == 'tax'
                                                  ? Icons.verified_outlined
                                                  : Icons.handyman_outlined),
                                        size: 19,
                                      ),
                                    ),
                                    title: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13.5,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          IdFormatters.rupiah(log.totalCostIdr),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                    subtitle: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(height: 3),
                                        Text(
                                          '${IdFormatters.dateShort(DateTime.fromMillisecondsSinceEpoch(log.serviceDate))} • Odo: ${IdFormatters.km(log.odometerKm)} • Oleh: ${log.authorName}',
                                          style: const TextStyle(fontSize: 11.5),
                                        ),
                                        if (log.logType == 'fuel' &&
                                            log.fuelLitres != null)
                                          Builder(
                                            builder: (context) {
                                              final kml = liveFuelKml[log.id];
                                              return Text(
                                                kml != null
                                                    ? 'Isi ${IdFormatters.litres(log.fuelLitres!)} • Efisiensi: ${IdFormatters.kmPerLitre(kml)}'
                                                    : (log.odometerKm <= 0
                                                          ? 'Isi ${IdFormatters.litres(log.fuelLitres!)} • Tanpa odometer (diakumulasi)'
                                                          : 'Isi ${IdFormatters.litres(log.fuelLitres!)} • (Patokan awal BBM)'),
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color:
                                                      theme.colorScheme.primary,
                                                ),
                                              );
                                            },
                                          ),
                                        if (log.nextDueDate != null ||
                                            log.nextDueOdometerKm != null)
                                          Text(
                                            'Jadwal berikutnya: '
                                            '${log.nextDueOdometerKm != null ? IdFormatters.km(log.nextDueOdometerKm!) : ''}'
                                            '${log.nextDueOdometerKm != null && log.nextDueDate != null ? ' / ' : ''}'
                                            '${log.nextDueDate != null ? IdFormatters.dateShort(DateTime.fromMillisecondsSinceEpoch(log.nextDueDate!)) : ''}',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: Color(0xFFD97706),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        if (log.note.isNotEmpty)
                                          Text(
                                            log.note,
                                            style: const TextStyle(fontSize: 12),
                                          ),
                                      ],
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 19,
                                      ),
                                      onPressed: () => vehicleRepo
                                          .softDeleteVehicleLog(log.id),
                                    ),
                                  ),
                                );
                              }),
                          ],
                        );
                      },
                    );
                      },
                    ),
            );
          },
        );
      },
    );
  }

  Future<void> _showVehicleForm(
    BuildContext context,
    VehicleRepository repo, {
    Vehicle? existing,
  }) async {
    var vehicleType = existing?.vehicleType ?? 'bike';
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final plateCtrl = TextEditingController(text: existing?.plateNumber ?? '');
    final brandCtrl = TextEditingController(text: existing?.brandModel ?? '');
    final yearCtrl = TextEditingController(
      text: (existing?.year ?? DateTime.now().year).toString(),
    );
    final odoCtrl = TextEditingController(
      text: existing == null
          ? '0'
          : ((existing.initialOdometerKm > 0
                    ? existing.initialOdometerKm
                    : existing.currentOdometerKm)
                .toString()),
    );
    final estTaxCtrl = TextEditingController(
      text: existing != null && existing.estimatedTaxIdr > 0
          ? IdFormatters.digitsOnlyFormatted(existing.estimatedTaxIdr)
          : '',
    );
    DateTime? annualTaxDate = existing?.annualTaxDueDate != null
        ? DateTime.fromMillisecondsSinceEpoch(existing!.annualTaxDueDate!)
        : DateTime.now().add(const Duration(days: 90));
    DateTime? fiveYearTaxDate = existing?.fiveYearTaxDueDate != null
        ? DateTime.fromMillisecondsSinceEpoch(existing!.fiveYearTaxDueDate!)
        : null;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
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
                      ? 'Tambah Motor / Mobil'
                      : 'Edit Data Kendaraan',
                  style: Theme.of(
                    ctx,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'bike',
                      label: Text('Motor (2D Bike)'),
                      icon: Icon(Icons.two_wheeler),
                    ),
                    ButtonSegment(
                      value: 'car',
                      label: Text('Mobil (2D Car)'),
                      icon: Icon(Icons.directions_car),
                    ),
                  ],
                  selected: {vehicleType},
                  onSelectionChanged: (s) =>
                      setLocal(() => vehicleType = s.first),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nama Panggilan Kendaraan',
                    hintText: 'Mis. Vario Harian / Avanza Keluarga',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: plateCtrl,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'Plat Nomor',
                          hintText: 'B 1234 XYZ',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: yearCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Tahun',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: brandCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Merk / Tipe',
                          hintText: 'Honda Vario 160',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: odoCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Odometer Awal (km)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: estTaxCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [IdrCurrencyInputFormatter()],
                  decoration: const InputDecoration(
                    labelText: 'Estimasi Pajak Tahunan STNK (Rp)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: annualTaxDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2040),
                          );
                          if (picked != null) {
                            setLocal(() => annualTaxDate = picked);
                          }
                        },
                        icon: const Icon(Icons.event, size: 16),
                        label: Text(
                          annualTaxDate != null
                              ? 'STNK: ${IdFormatters.dateShort(annualTaxDate!)}'
                              : 'Jatuh Tempo STNK',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate:
                                fiveYearTaxDate ??
                                DateTime.now().add(const Duration(days: 730)),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2045),
                          );
                          if (picked != null) {
                            setLocal(() => fiveYearTaxDate = picked);
                          }
                        },
                        icon: const Icon(Icons.badge_outlined, size: 16),
                        label: Text(
                          fiveYearTaxDate != null
                              ? 'Plat 5Th: ${IdFormatters.dateShort(fiveYearTaxDate!)}'
                              : 'Pajak 5 Tahunan',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () async {
                    if (nameCtrl.text.trim().isEmpty) return;
                    final initOdo = IdFormatters.parseDigits(odoCtrl.text);
                    final savedId = await repo.saveVehicle(
                      id: existing?.id,
                      name: nameCtrl.text,
                      vehicleType: vehicleType,
                      plateNumber: plateCtrl.text.isEmpty
                          ? '-'
                          : plateCtrl.text,
                      brandModel: brandCtrl.text,
                      year:
                          int.tryParse(yearCtrl.text) ?? DateTime.now().year,
                      initialOdometerKm: initOdo,
                      currentOdometerKm: initOdo,
                      annualTaxDueDate: annualTaxDate,
                      fiveYearTaxDueDate: fiveYearTaxDate,
                      estimatedTaxIdr: IdFormatters.parseDigits(
                        estTaxCtrl.text,
                      ),
                    );
                    if (mounted) {
                      setState(() => _selectedVehicleId = savedId);
                    }
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Simpan Kendaraan'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showFuelSheet(
    BuildContext context,
    VehicleRepository repo,
    Vehicle vehicle,
    List<Wallet> wallets, {
    List<VehicleLog> fuelLogs = const [],
    VehicleLog? existing,
  }) async {
    final odoCtrl = TextEditingController(
      text: existing != null && existing.odometerKm > 0
          ? existing.odometerKm.toString()
          : '',
    );
    final litresCtrl = TextEditingController(
      text: existing?.fuelLitres != null
          ? existing!.fuelLitres!.toStringAsFixed(2)
          : '',
    );
    final pricePerLitreCtrl = TextEditingController(
      text: IdFormatters.digitsOnlyFormatted(
        existing?.pricePerLitreIdr ?? 10000,
      ),
    );
    final totalCostCtrl = TextEditingController(
      text: existing != null
          ? IdFormatters.digitsOnlyFormatted(existing.totalCostIdr)
          : '',
    );
    final noteCtrl = TextEditingController(text: existing?.note ?? '');
    var walletId = existing?.walletId ??
        (wallets.isNotEmpty ? wallets.first.id : 'wallet-default-tunai');
    var serviceDate = existing != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.serviceDate)
        : DateTime.now();
    var lastEditedTotal = false;

    void recalcTotalFromLitres() {
      final l = IdFormatters.parseDecimal(litresCtrl.text);
      final p = IdFormatters.parseDigits(pricePerLitreCtrl.text);
      if (l > 0 && p > 0) {
        totalCostCtrl.text = IdFormatters.digitsOnlyFormatted((l * p).round());
      }
    }

    void recalcLitresFromTotal() {
      final total = IdFormatters.parseDigits(totalCostCtrl.text);
      final p = IdFormatters.parseDigits(pricePerLitreCtrl.text);
      if (total > 0 && p > 0) {
        litresCtrl.text = (total / p).toStringAsFixed(2);
      }
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) {
          final enteredOdo = IdFormatters.parseDigits(odoCtrl.text);
          final targetMs = serviceDate.millisecondsSinceEpoch;
          final priorLogs = fuelLogs
              .where((l) => l.id != existing?.id && l.serviceDate <= targetMs)
              .toList()
            ..sort((a, b) => a.serviceDate.compareTo(b.serviceDate));
          int? prevFuelOdo;
          var carriedLitres = 0.0;
          for (final l in priorLogs) {
            final fl = l.fuelLitres ?? 0;
            if (l.odometerKm <= 0) {
              if (prevFuelOdo != null && fl > 0) carriedLitres += fl;
            } else {
              prevFuelOdo = l.odometerKm;
              carriedLitres = fl;
            }
          }
          final deltaKm = prevFuelOdo != null ? enteredOdo - prevFuelOdo : 0;
          final previewKml =
              (prevFuelOdo != null && deltaKm > 0 && carriedLitres > 0)
              ? (deltaKm / carriedLitres)
              : null;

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
                        ? 'Isi BBM — ${vehicle.name}'
                        : 'Edit Isi BBM — ${vehicle.name}',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Odometer sebelumnya: ${IdFormatters.km(vehicle.currentOdometerKm)} • Otomatis tercatat ke Pengeluaran',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: odoCtrl,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setLocal(() {}),
                    decoration: InputDecoration(
                      labelText: 'Odometer Saat Ini (opsional)',
                      hintText: vehicle.currentOdometerKm > 0
                          ? 'Terakhir: ${IdFormatters.km(vehicle.currentOdometerKm)}'
                          : 'Boleh dikosongkan',
                      suffixText: 'km',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: pricePerLitreCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [IdrCurrencyInputFormatter()],
                          onChanged: (_) {
                            if (lastEditedTotal) {
                              recalcLitresFromTotal();
                            } else {
                              recalcTotalFromLitres();
                            }
                            setLocal(() {});
                          },
                          decoration: const InputDecoration(
                            labelText: 'Harga / Liter',
                            prefixText: 'Rp ',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: litresCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (_) {
                            lastEditedTotal = false;
                            recalcTotalFromLitres();
                            setLocal(() {});
                          },
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Liter',
                            suffixText: 'L',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: totalCostCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [IdrCurrencyInputFormatter()],
                    onChanged: (_) {
                      lastEditedTotal = true;
                      recalcLitresFromTotal();
                      setLocal(() {});
                    },
                    decoration: const InputDecoration(
                      labelText: 'Total Bayar BBM (Otomatis ke Pengeluaran)',
                      prefixText: 'Rp ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (previewKml != null) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Estimasi Efisiensi: ${IdFormatters.kmPerLitre(previewKml)} (Jarak tempuh +$deltaKm km)',
                        style: const TextStyle(
                          color: Color(0xFF166534),
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  if (wallets.isNotEmpty)
                    DropdownButtonFormField<String>(
                      initialValue: wallets.any((w) => w.id == walletId)
                          ? walletId
                          : wallets.first.id,
                      decoration: const InputDecoration(
                        labelText: 'Potong dari Dompet',
                        border: OutlineInputBorder(),
                      ),
                      items: wallets
                          .map(
                            (w) => DropdownMenuItem(
                              value: w.id,
                              child: Text(w.name),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setLocal(() => walletId = v);
                      },
                    ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: ctx,
                        initialDate: serviceDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (pickedDate == null || !ctx.mounted) return;
                      final pickedTime = await showTimePicker(
                        context: ctx,
                        initialTime: TimeOfDay.fromDateTime(serviceDate),
                      );
                      setLocal(() {
                        serviceDate = DateTime(
                          pickedDate.year,
                          pickedDate.month,
                          pickedDate.day,
                          pickedTime?.hour ?? serviceDate.hour,
                          pickedTime?.minute ?? serviceDate.minute,
                        );
                      });
                    },
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      'Tanggal: ${IdFormatters.dateTimeShort(serviceDate)}',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: noteCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Catatan (mis. Pertamax / Shell Super)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () async {
                      final odo = IdFormatters.parseDigits(odoCtrl.text);
                      final litres = IdFormatters.parseDecimal(litresCtrl.text);
                      final cost = IdFormatters.parseDigits(totalCostCtrl.text);
                      if (litres <= 0 && cost <= 0) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Isi jumlah liter atau total bayar BBM.',
                            ),
                          ),
                        );
                        return;
                      }
                      await repo.saveVehicleLog(
                        id: existing?.id,
                        vehicleId: vehicle.id,
                        logType: 'fuel',
                        componentPoint: 'fuel',
                        serviceDate: serviceDate,
                        odometerKm: odo,
                        fuelLitres: litres > 0 ? litres : null,
                        pricePerLitreIdr: IdFormatters.parseDigits(
                          pricePerLitreCtrl.text,
                        ),
                        totalCostIdr: cost,
                        walletId: walletId,
                        note: noteCtrl.text,
                      );
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Simpan BBM & Catat Pengeluaran'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showMaintenanceSheet(
    BuildContext context,
    VehicleRepository repo,
    Vehicle vehicle,
    List<Wallet> wallets, {
    required String initialPointKey,
    VehicleLog? existing,
  }) async {
    final allPoints = [
      ...VehicleCalculatorService.fixed2DPoints,
      VehicleCalculatorService.otherPoint,
    ];
    var pointKey = allPoints.any((p) => p.key == initialPointKey)
        ? initialPointKey
        : 'oil';
    final customLabelCtrl = TextEditingController(
      text: existing?.customCategoryLabel ?? '',
    );
    final odoCtrl = TextEditingController(
      text: (existing?.odometerKm ?? vehicle.currentOdometerKm).toString(),
    );
    final costCtrl = TextEditingController(
      text: existing != null
          ? IdFormatters.digitsOnlyFormatted(existing.totalCostIdr)
          : '',
    );
    final noteCtrl = TextEditingController(text: existing?.note ?? '');
    var walletId = existing?.walletId ??
        (wallets.isNotEmpty ? wallets.first.id : 'wallet-default-tunai');
    var serviceDate = existing != null
        ? DateTime.fromMillisecondsSinceEpoch(existing.serviceDate)
        : DateTime.now();

    int suggestedNextOdo(String key, int baseOdo) {
      final meta = VehicleCalculatorService.metaForKey(key);
      final delta = vehicle.vehicleType == 'bike'
          ? meta.defaultIntervalKmBike
          : meta.defaultIntervalKmCar;
      return baseOdo + delta;
    }

    final nextOdoCtrl = TextEditingController(
      text: suggestedNextOdo(pointKey, vehicle.currentOdometerKm).toString(),
    );
    final nextHoursCtrl = TextEditingController(
      text: (pointKey == 'oil' || pointKey == 'engine')
          ? (vehicle.vehicleType == 'bike' ? '50' : '100')
          : '',
    );
    final oilTopUpCtrl = TextEditingController();
    String? oilLevelStatus = pointKey == 'oil' ? 'normal' : null;
    DateTime? nextDueDate = DateTime.now().add(
      Duration(
        days: VehicleCalculatorService.metaForKey(
          pointKey,
        ).defaultIntervalDays,
      ),
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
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
                  'Catat Servis — ${vehicle.name}',
                  style: Theme.of(
                    ctx,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: pointKey,
                  decoration: const InputDecoration(
                    labelText: 'Titik Komponen 2D / Kategori',
                    border: OutlineInputBorder(),
                  ),
                  items: allPoints
                      .map(
                        (p) => DropdownMenuItem(
                          value: p.key,
                          child: Text(
                            p.isFixed2DPoint
                                ? 'Titik 2D: ${p.fullLabel}'
                                : p.fullLabel,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setLocal(() {
                      pointKey = v;
                      final currentOdo = IdFormatters.parseDigits(odoCtrl.text);
                      nextOdoCtrl.text = suggestedNextOdo(
                        v,
                        currentOdo,
                      ).toString();
                      nextDueDate = DateTime.now().add(
                        Duration(
                          days: VehicleCalculatorService.metaForKey(
                            v,
                          ).defaultIntervalDays,
                        ),
                      );
                    });
                  },
                ),
                if (pointKey == 'other') ...[
                  const SizedBox(height: 10),
                  TextField(
                    controller: customLabelCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nama Kategori Di Luar Titik Tetap',
                      hintText: 'Mis. Wiper / Lampu / Rantai / Cuci Salon',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: odoCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Odometer Saat Servis',
                          suffixText: 'km',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: costCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [IdrCurrencyInputFormatter()],
                        decoration: const InputDecoration(
                          labelText: 'Biaya Servis (Rp)',
                          prefixText: 'Rp ',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (wallets.isNotEmpty)
                  DropdownButtonFormField<String>(
                    initialValue: wallets.any((w) => w.id == walletId)
                        ? walletId
                        : wallets.first.id,
                    decoration: const InputDecoration(
                      labelText: 'Dompet Pembayaran (Masuk ke Pengeluaran)',
                      border: OutlineInputBorder(),
                    ),
                    items: wallets
                        .map(
                          (w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setLocal(() => walletId = v);
                    },
                  ),
                const SizedBox(height: 12),
                Text(
                  'Jadwal Servis Berikutnya (Next Schedule)',
                  style: Theme.of(
                    ctx,
                  ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nextOdoCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Target Odometer',
                          suffixText: 'km',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: nextDueDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2040),
                          );
                          setLocal(() => nextDueDate = picked);
                        },
                        icon: const Icon(Icons.notifications_active_outlined),
                        label: Text(
                          nextDueDate != null
                              ? IdFormatters.dateShort(nextDueDate!)
                              : 'Pilih Tgl',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                if (pointKey == 'oil' || pointKey == 'engine') ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: nextHoursCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Target Jam Jalan (Macet)',
                            suffixText: 'jam',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      if (pointKey == 'oil') ...[
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: oilTopUpCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Top-Up Oli (opsional)',
                              suffixText: 'L',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
                if (pointKey == 'oil') ...[
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: oilLevelStatus ?? 'normal',
                    decoration: const InputDecoration(
                      labelText: 'Kondisi Volume / Penguapan Oli',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'normal',
                        child: Text('Normal (Tidak berkurang)'),
                      ),
                      DropdownMenuItem(
                        value: 'berkurang',
                        child: Text('Berkurang / Menguap sedikit'),
                      ),
                      DropdownMenuItem(
                        value: 'kritis',
                        child: Text('Kritis / Cepat habis'),
                      ),
                    ],
                    onChanged: (v) => setLocal(() => oilLevelStatus = v),
                  ),
                ],
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: ctx,
                      initialDate: serviceDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (pickedDate == null || !ctx.mounted) return;
                    final pickedTime = await showTimePicker(
                      context: ctx,
                      initialTime: TimeOfDay.fromDateTime(serviceDate),
                    );
                    setLocal(() {
                      serviceDate = DateTime(
                        pickedDate.year,
                        pickedDate.month,
                        pickedDate.day,
                        pickedTime?.hour ?? serviceDate.hour,
                        pickedTime?.minute ?? serviceDate.minute,
                      );
                    });
                  },
                  icon: const Icon(Icons.calendar_today_outlined, size: 18),
                  label: Text(
                    'Tanggal Servis: ${IdFormatters.dateTimeShort(serviceDate)}',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Detail Part / Bengkel / Catatan',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () async {
                    final nextOdoVal = IdFormatters.parseDigits(
                      nextOdoCtrl.text,
                    );
                    final nextHoursVal = IdFormatters.parseDecimal(
                      nextHoursCtrl.text,
                    );
                    final topUpVal = IdFormatters.parseDecimal(
                      oilTopUpCtrl.text,
                    );
                    await repo.saveVehicleLog(
                      id: existing?.id,
                      vehicleId: vehicle.id,
                      logType: 'maintenance',
                      componentPoint: pointKey,
                      customCategoryLabel: pointKey == 'other'
                          ? (customLabelCtrl.text.trim().isEmpty
                                ? 'Perawatan Lainnya'
                                : customLabelCtrl.text.trim())
                          : null,
                      serviceDate: serviceDate,
                      odometerKm: IdFormatters.parseDigits(odoCtrl.text),
                      totalCostIdr: IdFormatters.parseDigits(costCtrl.text),
                      walletId: walletId,
                      nextDueDate: nextDueDate,
                      nextDueOdometerKm: nextOdoVal > 0 ? nextOdoVal : null,
                      nextDueEngineHours: nextHoursVal > 0
                          ? nextHoursVal
                          : null,
                      oilTopUpLitres: topUpVal > 0 ? topUpVal : null,
                      oilLevelStatus: pointKey == 'oil' ? oilLevelStatus : null,
                      note: noteCtrl.text,
                    );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Simpan Servis & Jadwal Berikutnya'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showTaxSheet(
    BuildContext context,
    VehicleRepository repo,
    Vehicle vehicle,
    List<Wallet> wallets,
  ) async {
    var taxType = 'annual_tax';
    final costCtrl = TextEditingController(
      text: vehicle.estimatedTaxIdr > 0
          ? IdFormatters.digitsOnlyFormatted(vehicle.estimatedTaxIdr)
          : '',
    );
    final noteCtrl = TextEditingController();
    var walletId = wallets.isNotEmpty
        ? wallets.first.id
        : 'wallet-default-tunai';
    final baseAnnual = vehicle.annualTaxDueDate != null
        ? DateTime.fromMillisecondsSinceEpoch(vehicle.annualTaxDueDate!)
        : DateTime.now();
    var nextTaxDue = DateTime(
      baseAnnual.year + 1,
      baseAnnual.month,
      baseAnnual.day,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Padding(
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
                  'Pembayaran Pajak — ${vehicle.name}',
                  style: Theme.of(
                    ctx,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'annual_tax',
                      label: Text('Pajak Tahunan STNK'),
                    ),
                    ButtonSegment(
                      value: 'five_year_tax',
                      label: Text('Pajak 5 Thn / Plat'),
                    ),
                  ],
                  selected: {taxType},
                  onSelectionChanged: (s) {
                    setLocal(() {
                      taxType = s.first;
                      final now = DateTime.now();
                      nextTaxDue = DateTime(
                        now.year + (taxType == 'annual_tax' ? 1 : 5),
                        baseAnnual.month,
                        baseAnnual.day,
                      );
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: costCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [IdrCurrencyInputFormatter()],
                  decoration: const InputDecoration(
                    labelText: 'Nominal Pajak Dibayar (Rp)',
                    prefixText: 'Rp ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                if (wallets.isNotEmpty)
                  DropdownButtonFormField<String>(
                    initialValue: wallets.any((w) => w.id == walletId)
                        ? walletId
                        : wallets.first.id,
                    decoration: const InputDecoration(
                      labelText: 'Dompet Pembayaran',
                      border: OutlineInputBorder(),
                    ),
                    items: wallets
                        .map(
                          (w) => DropdownMenuItem(
                            value: w.id,
                            child: Text(w.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setLocal(() => walletId = v);
                    },
                  ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: nextTaxDue,
                      firstDate: DateTime(2024),
                      lastDate: DateTime(2045),
                    );
                    if (picked != null) setLocal(() => nextTaxDue = picked);
                  },
                  icon: const Icon(Icons.event_repeat),
                  label: Text(
                    'Jatuh Tempo Pajak Berikutnya: ${IdFormatters.dateShort(nextTaxDue)}',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Catatan (mis. Samsat Digital / Biro Jasa)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () async {
                    await repo.saveVehicleLog(
                      vehicleId: vehicle.id,
                      logType: 'tax',
                      componentPoint: taxType,
                      serviceDate: DateTime.now(),
                      odometerKm: vehicle.currentOdometerKm,
                      totalCostIdr: IdFormatters.parseDigits(costCtrl.text),
                      walletId: walletId,
                      nextDueDate: nextTaxDue,
                      note: noteCtrl.text,
                    );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Simpan Pajak & Perbarui Jadwal'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SelectedPointDetailCard extends StatelessWidget {
  final PointStatusSnapshot snapshot;
  final VoidCallback onAddService;

  const _SelectedPointDetailCard({
    required this.snapshot,
    required this.onAddService,
  });

  @override
  Widget build(BuildContext context) {
    final color = Vehicle2DIllustration.colorForHealth(snapshot.health);
    final latest = snapshot.latestLog;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  snapshot.meta.fullLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  snapshot.statusText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                if (latest != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      'Servis terakhir: ${IdFormatters.dateShort(DateTime.fromMillisecondsSinceEpoch(latest.serviceDate))} di ${IdFormatters.km(latest.odometerKm)} (${IdFormatters.rupiah(latest.totalCostIdr)})',
                      style: const TextStyle(fontSize: 11.5),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonalIcon(
            onPressed: onAddService,
            icon: const Icon(Icons.add, size: 16),
            label: const Text('Servis Ini'),
          ),
        ],
      ),
    );
  }
}

class _ScheduleAlertTile extends StatelessWidget {
  final UpcomingVehicleSchedule schedule;

  const _ScheduleAlertTile({required this.schedule});

  @override
  Widget build(BuildContext context) {
    final color = Vehicle2DIllustration.colorForHealth(schedule.severity);
    final subtitleParts = <String>[];
    if (schedule.dueDate != null) {
      subtitleParts.add(
        'Jatuh tempo: ${IdFormatters.dateShort(schedule.dueDate!)}',
      );
    }
    if (schedule.dueOdometerKm != null) {
      subtitleParts.add('Target: ${IdFormatters.km(schedule.dueOdometerKm!)}');
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: color.withValues(alpha: 0.5)),
      ),
      child: ListTile(
        dense: true,
        leading: CircleAvatar(
          radius: 16,
          backgroundColor: color.withValues(alpha: 0.16),
          child: Icon(
            schedule.isTax
                ? Icons.assignment_late_outlined
                : Icons.schedule_rounded,
            color: color,
            size: 18,
          ),
        ),
        title: Text(
          schedule.title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
        subtitle: Text(
          subtitleParts.join(' • '),
          style: const TextStyle(fontSize: 11.5),
        ),
        trailing: schedule.estimatedCostIdr > 0
            ? Text(
                IdFormatters.rupiah(schedule.estimatedCostIdr),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  color: color,
                ),
              )
            : null,
      ),
    );
  }
}

class _FuelTrendChartCard extends StatelessWidget {
  final List<FuelTrendPoint> points;

  const _FuelTrendChartCard({required this.points});

  @override
  Widget build(BuildContext context) {
    final recent = points.length > 10
        ? points.sublist(points.length - 10)
        : points;
    final spots = List.generate(
      recent.length,
      (i) => FlSpot(i.toDouble(), recent[i].kmPerLitre),
    );

    final rawMin = recent
        .map((p) => p.kmPerLitre)
        .reduce((a, b) => a < b ? a : b);
    final rawMax = recent
        .map((p) => p.kmPerLitre)
        .reduce((a, b) => a > b ? a : b);
    final span = (rawMax - rawMin).abs();
    final step = span <= 15 ? 5.0 : (span <= 40 ? 10.0 : 20.0);
    final minY = (((rawMin - step * 0.5) / step).floor() * step)
        .clamp(0.0, double.infinity)
        .toDouble();
    var maxY = (((rawMax + step * 0.5) / step).ceil() * step).toDouble();
    if (maxY <= minY) maxY = minY + step;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tren Konsumsi BBM (km/Liter)',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 145,
              child: LineChart(
                LineChartData(
                  minY: minY,
                  maxY: maxY,
                  gridData: FlGridData(
                    show: true,
                    horizontalInterval: step,
                  ),
                  borderData: FlBorderData(show: false),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (touchedSpots) => touchedSpots.map((s) {
                        final idx = s.spotIndex;
                        final pt = (idx >= 0 && idx < recent.length)
                            ? recent[idx]
                            : null;
                        final dateStr = pt != null
                            ? '${IdFormatters.dateShort(pt.date)}\n'
                            : '';
                        return LineTooltipItem(
                          '$dateStr${IdFormatters.kmPerLitre(s.y)}',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: step,
                        reservedSize: 36,
                        getTitlesWidget: (value, meta) {
                          if ((value - minY).abs() < 0.01 ||
                              (value - maxY).abs() < 0.01 ||
                              ((value - minY) % step).abs() < 0.01) {
                            return SideTitleWidget(
                              meta: meta,
                              child: Text(
                                value.round().toString(),
                                style: const TextStyle(fontSize: 11),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      barWidth: 3,
                      color: Theme.of(context).colorScheme.primary,
                      dotData: const FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TripRecorderCard extends StatelessWidget {
  final Vehicle vehicle;
  final ActiveTripState state;
  final VoidCallback onStart;
  final VoidCallback onStop;

  const _TripRecorderCard({
    required this.vehicle,
    required this.state,
    required this.onStart,
    required this.onStop,
  });

  String _formatDuration(int totalSec) {
    final h = totalSec ~/ 3600;
    final m = (totalSec % 3600) ~/ 60;
    final s = totalSec % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isThisVehicle = state.isRecording && state.vehicleId == vehicle.id;

    return Card(
      elevation: 0,
      color: isThisVehicle
          ? const Color(0xFFFEF2F2)
          : theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isThisVehicle
              ? const Color(0xFFEF4444)
              : theme.colorScheme.primary.withValues(alpha: 0.35),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isThisVehicle ? Icons.fiber_manual_record : Icons.route,
                  color: isThisVehicle
                      ? const Color(0xFFDC2626)
                      : theme.colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isThisVehicle
                        ? 'Merekam Trail: ${state.vehicleName}'
                        : 'Rekam Perjalanan (Strava-style Offline)',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                if (!state.isRecording)
                  FilledButton.icon(
                    onPressed: onStart,
                    icon: const Icon(Icons.play_arrow, size: 18),
                    label: const Text('Mulai'),
                  )
                else if (isThisVehicle)
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFDC2626),
                    ),
                    onPressed: onStop,
                    icon: const Icon(Icons.stop, size: 18),
                    label: const Text('Stop & Simpan'),
                  )
                else
                  Text(
                    'Aktif di ${state.vehicleName}',
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
              ],
            ),
            if (isThisVehicle) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(state.durationSeconds),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '${state.distanceKm.toStringAsFixed(2)} km',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    '${state.currentSpeedKmh.toStringAsFixed(0)} km/j',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Macet ${(state.idleRatio * 100).round()}%',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFB91C1C),
                    ),
                  ),
                ],
              ),
              if (state.points.length >= 2) ...[
                const SizedBox(height: 8),
                TripRouteCanvas(points: state.points, height: 86),
              ],
            ] else
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  'Hitung jam kerja mesin & durasi macet Jakarta untuk jadwal ganti oli lebih akurat.',
                  style: TextStyle(fontSize: 11.5, color: Colors.black54),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OilEngineHoursCard extends StatelessWidget {
  final OilEngineHoursStats stats;

  const _OilEngineHoursCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = (stats.progressRatio * 100).clamp(0, 100).round();
    final barColor = stats.progressRatio >= 1.0
        ? const Color(0xFFEF4444)
        : (stats.progressRatio >= 0.8
              ? const Color(0xFFF59E0B)
              : const Color(0xFF10B981));

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.water_drop_outlined, size: 18, color: barColor),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Umur Oli Berbasis Jam Jalan & Macet',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  ),
                ),
                Text(
                  '${stats.effectiveWearHours.toStringAsFixed(1)} / ${stats.targetEngineHours.toStringAsFixed(0)} jam',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                    color: barColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            LinearProgressIndicator(
              value: stats.progressRatio.clamp(0.0, 1.0),
              color: barColor,
              minHeight: 7,
              borderRadius: BorderRadius.circular(6),
            ),
            const SizedBox(height: 6),
            Text(
              'Total di jalan: ${stats.hoursSinceLastOil.toStringAsFixed(1)} jam (${stats.trafficIdlePercent.round()}% macet) • ${stats.tripCountSinceLastOil} perjalanan ($pct%)'
              '${stats.totalOilTopUpLitres > 0 ? ' • Top-up oli: ${IdFormatters.litres(stats.totalOilTopUpLitres)}' : ''}'
              '${stats.latestOilLevelStatus != null ? ' • Level: ${stats.latestOilLevelStatus}' : ''}',
              style: const TextStyle(fontSize: 11.5, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
