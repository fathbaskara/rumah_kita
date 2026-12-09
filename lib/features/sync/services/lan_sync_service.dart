import 'dart:async';
import 'dart:convert';
import 'dart:io';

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

  HttpServer? _server;
  RawDatagramSocket? _beacon;
  Timer? _beaconTimer;
  final StreamController<String> _events = StreamController.broadcast();

  LanSyncService({
    required this.engine,
    required this.profile,
    required this.afterMerge,
  });

  Stream<String> get events => _events.stream;
  bool get isHosting => _server != null;

  static Future<String?> localIp() async {
    final ifaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
      includeLoopback: false,
    );
    for (final i in ifaces) {
      for (final a in i.addresses) {
        if (!a.isLoopback) return a.address;
      }
    }
    return null;
  }

  Future<void> startHosting() async {
    if (_server != null) return;
    _server = await HttpServer.bind(InternetAddress.anyIPv4, kSyncHttpPort);
    _server!.listen(_handle);
    _beacon = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    _beacon!.broadcastEnabled = true;
    _beaconTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      final p = profile();
      final msg = utf8.encode(
        jsonEncode({
          'app': 'rumah_kita',
          'name': p.displayName,
          'role': p.role,
          'port': kSyncHttpPort,
        }),
      );
      _beacon?.send(msg, InternetAddress('255.255.255.255'), kSyncUdpPort);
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
      final mine = await engine.exportPayload(
        deviceId: p.deviceId,
        name: p.displayName,
        role: p.role,
      );
      req.response.headers.contentType = ContentType.json;
      req.response.write(jsonEncode({'payload': mine}));
      await req.response.close();
      _events.add(
        'Sinkron dengan ${incoming['name']}: ${merged.summary()}',
      );
    } catch (e) {
      req.response.statusCode = 500;
      req.response.write(jsonEncode({'error': e.toString()}));
      await req.response.close();
    }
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
        final msg = (jsonDecode(text) as Map)['error'] ?? 'HTTP ${res.statusCode}';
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
