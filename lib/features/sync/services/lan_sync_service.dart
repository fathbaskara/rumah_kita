import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:network_info_plus/network_info_plus.dart';

import '../../../core/profile/device_profile.dart';
import '../domain/chronological_merge_engine.dart';

const int kSyncHttpPort = 45455;
const int kSyncUdpPort = 45454;

class DiscoveredPeer {
  final String name;
  final String role;
  final String ip;
  final int port;

  const DiscoveredPeer(this.name, this.role, this.ip, this.port);
}

typedef SyncReport = ({MergeResult merged, String peerName, String peerRole});

class LanSyncService {
  final ChronologicalMergeEngine engine;
  final DeviceProfile Function() profile;
  final Future<void> Function() afterMerge;
  void Function(String peerName, String peerRole, MergeResult merged)?
  onHostSynced;

  HttpServer? _server;
  RawDatagramSocket? _beacon;
  Timer? _beaconTimer;
  final StreamController<String> _events = StreamController.broadcast();

  LanSyncService({
    required this.engine,
    required this.profile,
    required this.afterMerge,
    this.onHostSynced,
  });

  Stream<String> get events => _events.stream;
  bool get isHosting => _server != null;
  int? get boundPort => _server?.port;

  static Future<List<String>> localIps() async {
    final result = <String>[];
    try {
      final wifiIp = await NetworkInfo().getWifiIP();
      if (wifiIp != null && wifiIp.isNotEmpty && !wifiIp.startsWith('127.')) {
        result.add(wifiIp);
      }
    } catch (_) {}

    try {
      final ifaces = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
      );
      final preferred = <String>[];
      final fallback = <String>[];

      for (final iface in ifaces) {
        final name = iface.name.toLowerCase();
        if (name.contains('rmnet') ||
            name.contains('ccmni') ||
            name.contains('pdp') ||
            name.contains('tun')) {
          continue;
        }
        final isWifiOrAp =
            name.contains('wlan') ||
            name.contains('ap') ||
            name.contains('swlan') ||
            name.contains('wifi') ||
            name.contains('eth') ||
            name.contains('en');
        for (final addr in iface.addresses) {
          if (addr.isLoopback) continue;
          if (isWifiOrAp) {
            preferred.add(addr.address);
          } else {
            fallback.add(addr.address);
          }
        }
      }

      for (final ip in [...preferred, ...fallback]) {
        if (!result.contains(ip)) result.add(ip);
      }
    } catch (_) {}

    return result;
  }

  static Future<String?> localIp() async {
    final ips = await localIps();
    return ips.isNotEmpty ? ips.first : null;
  }

  static String? _subnetBroadcast(String ip) {
    final parts = ip.split('.');
    if (parts.length != 4) return null;
    return '${parts[0]}.${parts[1]}.${parts[2]}.255';
  }

  Future<void> startHosting({int port = kSyncHttpPort}) async {
    if (_server != null) return;
    _server = await HttpServer.bind(InternetAddress.anyIPv4, port);
    _server!.listen(_handle);
    _beacon = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    _beacon!.broadcastEnabled = true;
    final actualPort = _server!.port;

    _beaconTimer = Timer.periodic(const Duration(seconds: 2), (_) async {
      final p = profile();
      final msg = utf8.encode(
        jsonEncode({
          'app': 'rumah_kita',
          'name': p.displayName,
          'role': p.role,
          'port': actualPort,
        }),
      );
      final targets = <String>{'255.255.255.255'};
      for (final ip in await localIps()) {
        final bcast = _subnetBroadcast(ip);
        if (bcast != null) targets.add(bcast);
      }
      for (final target in targets) {
        try {
          _beacon?.send(msg, InternetAddress(target), kSyncUdpPort);
        } catch (_) {}
      }
    });
    _events.add('Menunggu pasangan terhubung...');
  }

  Future<void> stopHosting() async {
    _beaconTimer?.cancel();
    _beacon?.close();
    await _server?.close(force: true);
    _server = null;
    _beacon = null;
  }

  Future<void> dispose() async {
    await stopHosting();
    if (!_events.isClosed) {
      await _events.close();
    }
  }

  Future<void> _handle(HttpRequest req) async {
    try {
      if (req.method != 'POST' || req.uri.path != '/sync') {
        req.response.statusCode = 404;
        await req.response.close();
        return;
      }
      final body = jsonDecode(await utf8.decoder.bind(req).join()) as Map;
      final p = profile();
      if (body['code'] != p.pairingCode) {
        req.response.statusCode = 403;
        req.response.write(jsonEncode({'error': 'Kode pairing salah'}));
        await req.response.close();
        return;
      }
      final incoming = (body['payload'] as Map).cast<String, dynamic>();
      final merged = await engine.applyPayload(incoming);
      await afterMerge();
      final peerName = (incoming['name'] ?? '-') as String;
      final peerRole = (incoming['role'] ?? '-') as String;
      onHostSynced?.call(peerName, peerRole, merged);

      final mine = await engine.exportPayload(
        deviceId: p.deviceId,
        name: p.displayName,
        role: p.role,
      );
      req.response.headers.contentType = ContentType.json;
      req.response.write(jsonEncode({'payload': mine}));
      await req.response.close();
      final sameRoleWarn = (peerRole == p.role)
          ? ' (PERHATIAN: Kedua HP sama-sama berprofil ${p.role}!)'
          : '';
      _events.add(
        'Sinkron 2 arah dengan $peerName: ${merged.summary()}$sameRoleWarn',
      );
    } catch (e) {
      req.response.statusCode = 500;
      req.response.write(jsonEncode({'error': e.toString()}));
      await req.response.close();
    }
  }

  /// Client side: try each candidate IP until one connects for 2-way sync.
  Future<SyncReport> syncWithAny({
    required List<String> ips,
    int port = kSyncHttpPort,
    required String code,
  }) async {
    Object? lastError;
    for (final ip in ips) {
      final trimmed = ip.trim();
      if (trimmed.isEmpty) continue;
      try {
        return await syncWith(ip: trimmed, port: port, code: code);
      } catch (e) {
        lastError = e;
      }
    }
    throw lastError ?? Exception('Tidak ada alamat IP host yang valid.');
  }

  /// Client side: push my data, receive peer's data, merge it locally.
  Future<SyncReport> syncWith({
    required String ip,
    int port = kSyncHttpPort,
    required String code,
  }) async {
    final p = profile();
    final mine = await engine.exportPayload(
      deviceId: p.deviceId,
      name: p.displayName,
      role: p.role,
    );
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 6);
    try {
      final req = await client.post(ip, port, '/sync');
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode({'code': code, 'payload': mine}));
      final res = await req.close();
      final text = await utf8.decoder.bind(res).join();
      if (res.statusCode != 200) {
        final msg =
            (jsonDecode(text) as Map)['error'] ?? 'HTTP ${res.statusCode}';
        throw Exception(msg);
      }
      final theirs = ((jsonDecode(text) as Map)['payload'] as Map)
          .cast<String, dynamic>();
      final merged = await engine.applyPayload(theirs);
      await afterMerge();
      return (
        merged: merged,
        peerName: (theirs['name'] ?? '-') as String,
        peerRole: (theirs['role'] ?? '-') as String,
      );
    } finally {
      client.close(force: true);
    }
  }

  static Future<List<DiscoveredPeer>> discover({
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final found = <String, DiscoveredPeer>{};
    final socket = await RawDatagramSocket.bind(
      InternetAddress.anyIPv4,
      kSyncUdpPort,
      reuseAddress: true,
      reusePort: false,
    );
    final sub = socket.listen((evt) {
      if (evt != RawSocketEvent.read) return;
      final d = socket.receive();
      if (d == null) return;
      try {
        final m = jsonDecode(utf8.decode(d.data)) as Map;
        if (m['app'] != 'rumah_kita') return;
        found[d.address.address] = DiscoveredPeer(
          m['name'] as String,
          m['role'] as String,
          d.address.address,
          m['port'] as int,
        );
      } catch (_) {}
    });
    await Future<void>.delayed(timeout);
    await sub.cancel();
    socket.close();
    return found.values.toList();
  }
}
