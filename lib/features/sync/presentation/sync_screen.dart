import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../database/app_database.dart';
import '../../assets/data/asset_repository.dart';
import '../../finance/data/finance_repository.dart';
import '../../vehicles/data/vehicle_repository.dart';
import '../domain/chronological_merge_engine.dart';
import '../services/lan_sync_service.dart';
import 'external_import_screen.dart';

final mergeEngineProvider = Provider<ChronologicalMergeEngine>((ref) {
  return ChronologicalMergeEngine(
    ref.watch(appDatabaseProvider),
    ref.watch(hlcClockProvider),
  );
});

final lanSyncServiceProvider = Provider<LanSyncService>((ref) {
  final svc = LanSyncService(
    engine: ref.watch(mergeEngineProvider),
    profile: () => ref.read(deviceProfileProvider),
    afterMerge: () async {
      await ref.read(vehicleRepositoryProvider).recomputeAllVehiclesAfterSync();
      await ref.read(assetRepositoryProvider).reconcileAssetsAfterSync();
    },
  );
  ref.onDispose(svc.dispose);
  return svc;
});

class SyncScreen extends ConsumerStatefulWidget {
  const SyncScreen({super.key});

  @override
  ConsumerState<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends ConsumerState<SyncScreen> {
  List<String> _ips = const [];
  bool _hosting = false;
  bool _busy = false;
  String _status = '';
  List<DiscoveredPeer> _peers = const [];
  final _ipCtrl = TextEditingController();
  StreamSubscription<String>? _eventSub;

  String? get _ip => _ips.isNotEmpty ? _ips.first : null;

  @override
  void initState() {
    super.initState();
    _refreshIps();
    final svc = ref.read(lanSyncServiceProvider);
    svc.onHostSynced = (peerName, peerRole, merged) {
      _logHistory(peerName, peerRole, merged, 'wifi_host');
    };
    _eventSub = svc.events.listen((e) {
      if (mounted) setState(() => _status = e);
    });
  }

  Future<void> _refreshIps() async {
    final ips = await LanSyncService.localIps();
    if (mounted) setState(() => _ips = ips);
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    _ipCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleHost() async {
    final svc = ref.read(lanSyncServiceProvider);
    if (_hosting) {
      await svc.stopHosting();
    } else {
      await _refreshIps();
      await svc.startHosting();
    }
    setState(() => _hosting = svc.isHosting);
  }

  Future<void> _syncTo(List<String> ips, int port) async {
    if (ips.isEmpty) {
      setState(
        () => _status =
            'Gagal: QR/Host tidak memiliki alamat IP Wi-Fi atau Hotspot.',
      );
      return;
    }
    setState(() {
      _busy = true;
      _status = 'Menyinkronkan 2 arah dengan ${ips.first}...';
    });
    try {
      final profile = ref.read(deviceProfileProvider);
      final r = await ref
          .read(lanSyncServiceProvider)
          .syncWithAny(ips: ips, port: port, code: profile.pairingCode);
      await _logHistory(r.peerName, r.peerRole, r.merged, 'wifi');
      final sameRoleWarn = (r.peerRole == profile.role)
          ? '\nPERHATIAN: Kedua HP sama-sama berprofil ${profile.role}. Ubah salah satu di tab Keuangan.'
          : '';
      setState(
        () => _status =
            'Sinkron 2 arah dengan ${r.peerName}: ${r.merged.summary()}$sameRoleWarn',
      );
    } catch (e) {
      setState(() => _status = 'Gagal: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _logHistory(
    String peer,
    String role,
    MergeResult m,
    String method,
  ) async {
    final db = ref.read(appDatabaseProvider);
    await db
        .into(db.syncHistoryLogs)
        .insert(
          SyncHistoryLogsCompanion.insert(
            id: const Uuid().v4(),
            peerDeviceId: peer,
            peerName: peer,
            peerRole: role,
            syncedAt: DateTime.now().millisecondsSinceEpoch,
            sentCount: 0,
            receivedCount: m.inserted + m.updated,
            lastPeerHlc: '',
            syncMethod: method,
            summary: m.summary(),
          ),
        );
  }

  Future<void> _discover() async {
    setState(() {
      _busy = true;
      _status = 'Mencari pasangan di jaringan...';
    });
    try {
      final peers = await LanSyncService.discover();
      setState(() {
        _peers = peers;
        _status = peers.isEmpty
            ? 'Tidak ditemukan. Pastikan pasangan menekan "Jadi Host" di Wi-Fi/hotspot yang sama.'
            : 'Ditemukan ${peers.length} perangkat.';
      });
    } catch (e) {
      setState(() => _status = 'Gagal mencari: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _scanQr() async {
    final raw = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const _QrScanPage()),
    );
    if (raw == null) return;
    final parts = raw.split('|');
    if (parts.length >= 4 && parts[0] == 'rk') {
      final p = ref.read(deviceProfileProvider);
      await ref
          .read(deviceProfileProvider.notifier)
          .updateProfile(p.copyWith(pairingCode: parts[3]));
      final candidateIps = parts[1]
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();
      await _syncTo(candidateIps, int.tryParse(parts[2]) ?? kSyncHttpPort);
    } else {
      setState(() => _status = 'QR tidak dikenali.');
    }
  }

  Future<void> _exportFile() async {
    final p = ref.read(deviceProfileProvider);
    final engine = ref.read(mergeEngineProvider);
    final payload = await engine.exportPayload(
      deviceId: p.deviceId,
      name: p.displayName,
      role: p.role,
    );
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/rumahkita_${p.role.toLowerCase()}.rkjson');
    await file.writeAsString(engine.encode(payload));
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: 'Data sinkron RumahKita'),
    );
  }

  Future<void> _importFile() async {
    final res = await FilePicker.pickFiles();
    final path = res.isEmpty ? null : res.first.path;
    if (path == null) return;
    try {
      final map = jsonDecode(await File(path).readAsString()) as Map;
      final merged = await ref
          .read(mergeEngineProvider)
          .applyPayload(map.cast<String, dynamic>());
      await ref.read(vehicleRepositoryProvider).recomputeAllVehiclesAfterSync();
      await ref.read(assetRepositoryProvider).reconcileAssetsAfterSync();
      await _logHistory('${map['name']}', '${map['role']}', merged, 'file');
      setState(() => _status = 'Impor berhasil: ${merged.summary()}');
    } catch (e) {
      setState(() => _status = 'Impor gagal: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(deviceProfileProvider);
    final db = ref.watch(appDatabaseProvider);
    final theme = Theme.of(context);
    final qrData = 'rk|${_ips.join(',')}|$kSyncHttpPort|${profile.pairingCode}';

    return Scaffold(
      appBar: AppBar(title: const Text('Sinkron Suami & Istri')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Identitas HP ini',
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Suami', label: Text('Suami'), icon: Icon(Icons.face)),
              ButtonSegment(value: 'Istri', label: Text('Istri'), icon: Icon(Icons.face_3)),
            ],
            selected: {profile.role},
            onSelectionChanged: (s) async {
              final newRole = s.first;
              await ref
                  .read(deviceProfileProvider.notifier)
                  .updateProfile(
                    profile.copyWith(
                      role: newRole,
                      displayName: newRole,
                      hasSelectedRole: true,
                    ),
                  );
              await ref
                  .read(financeRepositoryProvider)
                  .reassignDeviceRecordsToRole(
                    deviceId: profile.deviceId,
                    newRole: newRole,
                  );
            },
          ),
          const SizedBox(height: 10),
          TextFormField(
            key: ValueKey(profile.pairingCode),
            initialValue: profile.pairingCode,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Kode Pairing (harus sama di kedua HP)',
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => ref
                .read(deviceProfileProvider.notifier)
                .updateProfile(profile.copyWith(pairingCode: v.trim())),
          ),
          const SizedBox(height: 18),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Text(
                    '1) Satu HP jadi Host  •  2) HP lain Cari / Scan QR',
                    style: theme.textTheme.labelLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Wi-Fi rumah atau hotspot salah satu HP (tanpa internet). IP: ${_ip ?? 'tidak terdeteksi'}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: _toggleHost,
                    icon: Icon(_hosting ? Icons.stop : Icons.wifi_tethering),
                    label: Text(_hosting ? 'Hentikan Host' : 'Jadi Host (Tampilkan QR)'),
                  ),
                  if (_hosting && _ip != null) ...[
                    const SizedBox(height: 12),
                    QrImageView(data: qrData, size: 190),
                  ] else if (_hosting && _ip == null) ...[
                    const SizedBox(height: 10),
                    Text(
                      'IP Wi-Fi/Hotspot tidak terdeteksi. Aktifkan Wi-Fi atau Hotspot lalu ketuk Refresh IP.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.colorScheme.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    OutlinedButton.icon(
                      onPressed: _refreshIps,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Refresh IP'),
                    ),
                  ],
                  const Divider(height: 28),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: _busy ? null : _discover,
                        icon: const Icon(Icons.radar),
                        label: const Text('Cari Otomatis'),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: _busy ? null : _scanQr,
                        icon: const Icon(Icons.qr_code_scanner),
                        label: const Text('Scan QR'),
                      ),
                    ],
                  ),
                  for (final peer in _peers)
                    ListTile(
                      leading: const Icon(Icons.phone_android),
                      title: Text('HP ${peer.name}'),
                      subtitle: Text('${peer.ip}:${peer.port}'),
                      trailing: FilledButton(
                        onPressed: _busy ? null : () => _syncTo([peer.ip], peer.port),
                        child: const Text('Sinkron'),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _ipCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Atau IP manual',
                            hintText: '192.168.43.1',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: _busy || _ipCtrl.text.trim().isEmpty
                            ? null
                            : () => _syncTo([_ipCtrl.text.trim()], kSyncHttpPort),
                        child: const Text('Sinkron'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_busy) const Padding(
            padding: EdgeInsets.only(top: 12),
            child: LinearProgressIndicator(),
          ),
          if (_status.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                _status,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            'Cadangan via File (Quick Share / Bluetooth)',
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _exportFile,
                  icon: const Icon(Icons.ios_share),
                  label: const Text('Ekspor'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _importFile,
                  icon: const Icon(Icons.file_open_outlined),
                  label: const Text('Impor & Gabung'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 0,
            color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: const Icon(Icons.auto_awesome_outlined),
              title: const Text(
                'Impor dari Aplikasi Lain (via Prompt AI)',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
              ),
              subtitle: const Text(
                'Salin prompt untuk ChatGPT/Gemini agar ekspor aplikasi lama dikonversi ke RumahKita.',
                style: TextStyle(fontSize: 11.5),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ExternalImportScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Riwayat Sinkron',
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          StreamBuilder<List<SyncHistoryLog>>(
            stream: (db.select(db.syncHistoryLogs)
                  ..orderBy([(l) => OrderingTerm.desc(l.syncedAt)])
                  ..limit(10))
                .watch(),
            builder: (context, snap) {
              final logs = snap.data ?? const <SyncHistoryLog>[];
              if (logs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text('Belum ada.', style: TextStyle(color: Colors.grey)),
                );
              }
              return Column(
                children: logs
                    .map(
                      (l) => ListTile(
                        dense: true,
                        leading: Icon(l.syncMethod == 'file' ? Icons.description_outlined : Icons.wifi),
                        title: Text('${l.peerName} • ${l.summary}'),
                        subtitle: Text(
                          IdFormatters.dateTimeShort(
                            DateTime.fromMillisecondsSinceEpoch(l.syncedAt),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QrScanPage extends StatefulWidget {
  const _QrScanPage();

  @override
  State<_QrScanPage> createState() => _QrScanPageState();
}

class _QrScanPageState extends State<_QrScanPage> {
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR Host')),
      body: MobileScanner(
        onDetect: (capture) {
          if (_done) return;
          final v = capture.barcodes.firstOrNull?.rawValue;
          if (v != null) {
            _done = true;
            Navigator.pop(context, v);
          }
        },
      ),
    );
  }
}
