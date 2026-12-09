import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

class TrailPoint {
  final double lat;
  final double lng;
  final double speedKmh;
  final int elapsedSec;

  const TrailPoint({
    required this.lat,
    required this.lng,
    required this.speedKmh,
    required this.elapsedSec,
  });

  List<num> toCompactJson() => [
    double.parse(lat.toStringAsFixed(6)),
    double.parse(lng.toStringAsFixed(6)),
    double.parse(speedKmh.toStringAsFixed(1)),
    elapsedSec,
  ];

  static List<TrailPoint> decodeList(String jsonStr) {
    try {
      final raw = jsonDecode(jsonStr) as List;
      return raw
          .whereType<List>()
          .where((e) => e.length >= 4)
          .map(
            (e) => TrailPoint(
              lat: (e[0] as num).toDouble(),
              lng: (e[1] as num).toDouble(),
              speedKmh: (e[2] as num).toDouble(),
              elapsedSec: (e[3] as num).toInt(),
            ),
          )
          .toList();
    } catch (_) {
      return const [];
    }
  }

  static String encodeList(List<TrailPoint> points) {
    // Downsample if very long (> 600 pts) to keep SQLite & LAN sync lean
    final list = points.length <= 600
        ? points
        : _downsample(points, 600);
    return jsonEncode(list.map((p) => p.toCompactJson()).toList());
  }

  static List<TrailPoint> _downsample(List<TrailPoint> pts, int maxPts) {
    final step = pts.length / maxPts;
    final out = <TrailPoint>[];
    for (var i = 0; i < maxPts - 1; i++) {
      out.add(pts[(i * step).floor()]);
    }
    out.add(pts.last);
    return out;
  }
}

class ActiveTripState {
  final bool isRecording;
  final String? vehicleId;
  final String? vehicleName;
  final int startOdometerKm;
  final DateTime? startedAt;
  final int durationSeconds;
  final int movingSeconds;
  final int idleSeconds;
  final double distanceKm;
  final double currentSpeedKmh;
  final double maxSpeedKmh;
  final List<TrailPoint> points;
  final String? errorMessage;

  const ActiveTripState({
    this.isRecording = false,
    this.vehicleId,
    this.vehicleName,
    this.startOdometerKm = 0,
    this.startedAt,
    this.durationSeconds = 0,
    this.movingSeconds = 0,
    this.idleSeconds = 0,
    this.distanceKm = 0,
    this.currentSpeedKmh = 0,
    this.maxSpeedKmh = 0,
    this.points = const [],
    this.errorMessage,
  });

  double get avgSpeedKmh =>
      durationSeconds > 0 ? (distanceKm / (durationSeconds / 3600.0)) : 0;

  double get idleRatio =>
      durationSeconds > 0 ? (idleSeconds / durationSeconds) : 0;

  /// Traffic wear multiplier: heavy Jakarta idle/stop-and-go increases wear up to 1.6x.
  double get engineWearFactor => 1.0 + (idleRatio * 0.6);

  ActiveTripState copyWith({
    bool? isRecording,
    String? vehicleId,
    String? vehicleName,
    int? startOdometerKm,
    DateTime? startedAt,
    int? durationSeconds,
    int? movingSeconds,
    int? idleSeconds,
    double? distanceKm,
    double? currentSpeedKmh,
    double? maxSpeedKmh,
    List<TrailPoint>? points,
    String? errorMessage,
  }) {
    return ActiveTripState(
      isRecording: isRecording ?? this.isRecording,
      vehicleId: vehicleId ?? this.vehicleId,
      vehicleName: vehicleName ?? this.vehicleName,
      startOdometerKm: startOdometerKm ?? this.startOdometerKm,
      startedAt: startedAt ?? this.startedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      movingSeconds: movingSeconds ?? this.movingSeconds,
      idleSeconds: idleSeconds ?? this.idleSeconds,
      distanceKm: distanceKm ?? this.distanceKm,
      currentSpeedKmh: currentSpeedKmh ?? this.currentSpeedKmh,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      points: points ?? this.points,
      errorMessage: errorMessage,
    );
  }
}

class VehicleTripRecorderNotifier extends Notifier<ActiveTripState> {
  StreamSubscription<Position>? _posSub;
  Timer? _tickTimer;
  Position? _lastPos;
  DateTime? _lastPosTime;

  @override
  ActiveTripState build() {
    ref.onDispose(() {
      _posSub?.cancel();
      _tickTimer?.cancel();
    });
    return const ActiveTripState();
  }

  Future<bool> startRecording({
    required String vehicleId,
    required String vehicleName,
    required int currentOdometerKm,
  }) async {
    if (state.isRecording) return false;

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      state = state.copyWith(
        errorMessage: 'GPS belum aktif. Nyalakan Lokasi di HP terlebih dahulu.',
      );
      return false;
    }

    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      state = state.copyWith(
        errorMessage: 'Izin lokasi ditolak. Aktifkan izin lokasi untuk merekam rute.',
      );
      return false;
    }

    _lastPos = null;
    _lastPosTime = null;
    final now = DateTime.now();

    state = ActiveTripState(
      isRecording: true,
      vehicleId: vehicleId,
      vehicleName: vehicleName,
      startOdometerKm: currentOdometerKm,
      startedAt: now,
    );

    _tickTimer?.cancel();
    _tickTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!state.isRecording) return;
      final isMoving = state.currentSpeedKmh >= 3.0;
      // Decay speed to 0 if no GPS movement update for 8+ seconds (stopped in traffic)
      final stale =
          _lastPosTime != null &&
          DateTime.now().difference(_lastPosTime!).inSeconds >= 8;
      final effectiveSpeed = stale ? 0.0 : state.currentSpeedKmh;
      state = state.copyWith(
        durationSeconds: state.durationSeconds + 1,
        movingSeconds: state.movingSeconds + (isMoving && !stale ? 1 : 0),
        idleSeconds: state.idleSeconds + (isMoving && !stale ? 0 : 1),
        currentSpeedKmh: effectiveSpeed,
      );
    });

    final LocationSettings settings = defaultTargetPlatform == TargetPlatform.android
        ? AndroidSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 5,
            intervalDuration: const Duration(seconds: 3),
            foregroundNotificationConfig: ForegroundNotificationConfig(
              notificationTitle: 'RumahKita • Merekam Perjalanan',
              notificationText: 'Melacak rute & jam jalan $vehicleName (offline)',
              enableWakeLock: true,
            ),
          )
        : const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 5,
          );

    _posSub?.cancel();
    _posSub = Geolocator.getPositionStream(locationSettings: settings).listen(
      _onPosition,
      onError: (Object e) {
        state = state.copyWith(errorMessage: 'Gangguan GPS: $e');
      },
    );

    return true;
  }

  void _onPosition(Position pos) {
    if (!state.isRecording) return;
    final now = DateTime.now();
    var addKm = 0.0;
    var speedKmh = pos.speed >= 0 ? pos.speed * 3.6 : 0.0;

    if (_lastPos != null) {
      final meters = Geolocator.distanceBetween(
        _lastPos!.latitude,
        _lastPos!.longitude,
        pos.latitude,
        pos.longitude,
      );
      // Filter GPS jitter (< 3m) or wild teleportation (> 500m in 1s)
      if (meters >= 3.0 && meters <= 1000.0) {
        addKm = meters / 1000.0;
        if (speedKmh <= 0.1 && _lastPosTime != null) {
          final dtSec = math.max(1, now.difference(_lastPosTime!).inSeconds);
          speedKmh = (meters / dtSec) * 3.6;
        }
      }
    }

    _lastPos = pos;
    _lastPosTime = now;

    final elapsed = state.startedAt != null
        ? now.difference(state.startedAt!).inSeconds
        : state.durationSeconds;

    final updatedPoints = List<TrailPoint>.from(state.points)
      ..add(
        TrailPoint(
          lat: pos.latitude,
          lng: pos.longitude,
          speedKmh: speedKmh,
          elapsedSec: elapsed,
        ),
      );

    state = state.copyWith(
      distanceKm: state.distanceKm + addKm,
      currentSpeedKmh: speedKmh,
      maxSpeedKmh: math.max(state.maxSpeedKmh, speedKmh),
      points: updatedPoints,
    );
  }

  ActiveTripState stopRecording() {
    final finished = state;
    _posSub?.cancel();
    _posSub = null;
    _tickTimer?.cancel();
    _tickTimer = null;
    _lastPos = null;
    _lastPosTime = null;
    state = const ActiveTripState();
    return finished;
  }
}

final vehicleTripRecorderProvider =
    NotifierProvider<VehicleTripRecorderNotifier, ActiveTripState>(
      VehicleTripRecorderNotifier.new,
    );
