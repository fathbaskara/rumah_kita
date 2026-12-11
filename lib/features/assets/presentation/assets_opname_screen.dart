import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/formatters.dart';
import '../../../database/app_database.dart';
import '../data/asset_repository.dart';

class AssetsOpnameScreen extends ConsumerStatefulWidget {
  const AssetsOpnameScreen({super.key});

  @override
  ConsumerState<AssetsOpnameScreen> createState() => _AssetsOpnameScreenState();
}

class _AssetsOpnameScreenState extends ConsumerState<AssetsOpnameScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedRoom = 'Semua';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(assetRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aset & Stock Opname'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.inventory_2_outlined), text: 'Daftar Aset'),
            Tab(icon: Icon(Icons.fact_check_outlined), text: 'Stock Opname'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _AssetListTab(
            repo: repo,
            selectedRoom: _selectedRoom,
            onRoomChanged: (r) => setState(() => _selectedRoom = r),
            onEditAsset: (asset) => _showAssetForm(context, repo, asset: asset),
          ),
          _OpnameSessionsTab(repo: repo),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton.extended(
              onPressed: () => _showAssetForm(context, repo),
              icon: const Icon(Icons.add_box_outlined),
              label: const Text('Tambah Aset'),
            )
          : FloatingActionButton.extended(
              onPressed: () => _showNewOpnameDialog(context, repo),
              icon: const Icon(Icons.playlist_add_check),
              label: const Text('Mulai Opname'),
            ),
    );
  }

  Future<void> _showAssetForm(
    BuildContext context,
    AssetRepository repo, {
    Asset? asset,
  }) async {
    final nameCtrl = TextEditingController(text: asset?.name ?? '');
    final priceCtrl = TextEditingController(
      text: asset != null
          ? IdFormatters.digitsOnlyFormatted(asset.purchasePriceIdr)
          : '',
    );
    final qtyCtrl = TextEditingController(
      text: asset != null ? asset.expectedQty.toString() : '1',
    );
    final noteCtrl = TextEditingController(text: asset?.note ?? '');
    var category = asset?.category ?? AssetRepository.categories.first;
    var room = asset?.roomLocation ?? AssetRepository.rooms.first;
    var condition = asset?.condition ?? 'baik';
    var purchaseDate = asset != null
        ? DateTime.fromMillisecondsSinceEpoch(asset.purchaseDate)
        : DateTime.now();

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
                  asset == null ? 'Tambah Aset Rumah' : 'Edit Aset',
                  style: Theme.of(
                    ctx,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameCtrl,
                  autofocus: asset == null,
                  decoration: const InputDecoration(
                    labelText: 'Nama Barang / Aset',
                    hintText: 'Mis. Kulkas 2 Pintu / Laptop Kerja / BPKB',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue:
                            AssetRepository.categories.contains(category)
                            ? category
                            : AssetRepository.categories.last,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(),
                        ),
                        items: AssetRepository.categories
                            .map(
                              (c) => DropdownMenuItem(value: c, child: Text(c)),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setLocal(() => category = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: AssetRepository.rooms.contains(room)
                            ? room
                            : AssetRepository.rooms.last,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Lokasi Ruangan',
                          border: OutlineInputBorder(),
                        ),
                        items: AssetRepository.rooms
                            .map(
                              (r) => DropdownMenuItem(value: r, child: Text(r)),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setLocal(() => room = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: priceCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [IdrCurrencyInputFormatter()],
                        decoration: const InputDecoration(
                          labelText: 'Nilai Beli / Estimasi (Rp)',
                          prefixText: 'Rp ',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: qtyCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jml Seharusnya',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: condition,
                  decoration: const InputDecoration(
                    labelText: 'Kondisi Saat Ini',
                    border: OutlineInputBorder(),
                  ),
                  items: AssetRepository.conditionLabels.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setLocal(() => condition = v);
                  },
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: purchaseDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2035),
                    );
                    if (picked != null) {
                      setLocal(() => purchaseDate = picked);
                    }
                  },
                  icon: const Icon(Icons.event_outlined, size: 18),
                  label: Text(
                    'Tanggal Perolehan: ${IdFormatters.dateShort(purchaseDate)}',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Catatan (No. Seri, Garansi, Tempat Simpan)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () async {
                    if (nameCtrl.text.trim().isEmpty) return;
                    final qty = IdFormatters.parseDigits(qtyCtrl.text);
                    await repo.saveAsset(
                      id: asset?.id,
                      name: nameCtrl.text,
                      category: category,
                      roomLocation: room,
                      purchaseDate: purchaseDate,
                      purchasePriceIdr: IdFormatters.parseDigits(
                        priceCtrl.text,
                      ),
                      expectedQty: qty <= 0 ? 1 : qty,
                      condition: condition,
                      note: noteCtrl.text,
                    );
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Simpan Aset'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showNewOpnameDialog(
    BuildContext context,
    AssetRepository repo,
  ) async {
    final now = DateTime.now();
    final titleCtrl = TextEditingController(
      text: 'Stock Opname ${IdFormatters.monthYear(now)}',
    );
    final noteCtrl = TextEditingController();
    var roomFilter = 'Semua';

    final createdSessionId = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Mulai Sesi Stock Opname'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Judul Opname',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: roomFilter,
                decoration: const InputDecoration(
                  labelText: 'Cakupan Ruangan',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(
                    value: 'Semua',
                    child: Text('Seluruh Ruangan Rumah'),
                  ),
                  ...AssetRepository.rooms.map(
                    (r) => DropdownMenuItem(value: r, child: Text(r)),
                  ),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => roomFilter = v);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteCtrl,
                decoration: const InputDecoration(
                  labelText: 'Catatan Sesi (opsional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                final id = await repo.createStockOpnameSession(
                  title: titleCtrl.text,
                  roomFilter: roomFilter,
                  note: noteCtrl.text,
                );
                if (ctx.mounted) Navigator.pop(ctx, id);
              },
              child: const Text('Buat & Periksa'),
            ),
          ],
        ),
      ),
    );

    if (createdSessionId != null && context.mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => OpnameWorksheetScreen(
            sessionId: createdSessionId,
            sessionTitle: titleCtrl.text,
          ),
        ),
      );
    }
  }
}

class _AssetListTab extends StatelessWidget {
  final AssetRepository repo;
  final String selectedRoom;
  final ValueChanged<String> onRoomChanged;
  final ValueChanged<Asset> onEditAsset;

  const _AssetListTab({
    required this.repo,
    required this.selectedRoom,
    required this.onRoomChanged,
    required this.onEditAsset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rooms = ['Semua', ...AssetRepository.rooms];

    return StreamBuilder<List<Asset>>(
      stream: repo.watchActiveAssets(roomFilter: selectedRoom),
      builder: (context, snap) {
        final assets = snap.data ?? const <Asset>[];
        final totalValue = assets.fold<int>(
          0,
          (sum, a) => sum + (a.purchasePriceIdr * a.lastActualQty),
        );
        final issueCount = assets
            .where(
              (a) => a.lastActualQty != a.expectedQty || a.condition != 'baik',
            )
            .length;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          children: [
            // Overview Card
            Card(
              elevation: 0,
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.65),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Estimasi Nilai Aset Aktif',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            IdFormatters.rupiah(totalValue),
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${assets.length} jenis barang • $issueCount perlu perhatian/selisih',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.home_work_outlined,
                      size: 38,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Room Filter Chips
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: rooms.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final r = rooms[i];
                  return ChoiceChip(
                    label: Text(r),
                    selected: selectedRoom == r,
                    onSelected: (_) => onRoomChanged(r),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            if (assets.isEmpty)
              Card(
                elevation: 0,
                color: theme.colorScheme.surfaceContainerLow,
                child: const Padding(
                  padding: EdgeInsets.all(28),
                  child: Column(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 42,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Belum ada aset tercatat. Tambahkan aset rumah agar bisa diaudit lewat Stock Opname.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...assets.map((asset) {
                final diff = asset.lastActualQty - asset.expectedQty;
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: theme.colorScheme.outlineVariant),
                  ),
                  child: ListTile(
                    onTap: () => onEditAsset(asset),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            asset.name,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        _ConditionBadge(condition: asset.condition),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          '${asset.roomLocation} • ${asset.category} • ${IdFormatters.rupiah(asset.purchasePriceIdr)}/unit',
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text(
                              'Seharusnya: ${asset.expectedQty} | Aktual Opname: ${asset.lastActualQty}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: diff == 0
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.error,
                              ),
                            ),
                            if (diff != 0) ...[
                              const SizedBox(width: 6),
                              Text(
                                '(${diff > 0 ? '+$diff' : '$diff'})',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.error,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (asset.lastOpnameAt != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              'Opname terakhir: ${IdFormatters.dateTimeShort(DateTime.fromMillisecondsSinceEpoch(asset.lastOpnameAt!))} (${asset.authorName})',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: () => repo.softDeleteAsset(asset.id),
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}

class _OpnameSessionsTab extends StatelessWidget {
  final AssetRepository repo;

  const _OpnameSessionsTab({required this.repo});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<List<OpnameSessionSummary>>(
      stream: repo.watchOpnameSessions(),
      builder: (context, snap) {
        final sessions = snap.data ?? const <OpnameSessionSummary>[];
        if (sessions.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.fact_check_outlined,
                    size: 52,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Belum ada sesi Stock Opname.\nKetuk "Mulai Opname" untuk memeriksa kecocokan jumlah & kondisi aset rumah.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: sessions.length,
          itemBuilder: (context, i) {
            final s = sessions[i];
            final progress = s.totalItems > 0
                ? s.checkedItems / s.totalItems
                : 0.0;
            final isDone = s.session.status == 'completed';

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => OpnameWorksheetScreen(
                        sessionId: s.session.id,
                        sessionTitle: s.session.title,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              s.session.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isDone
                                  ? const Color(0xFFDCFCE7)
                                  : const Color(0xFFFEF3C7),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              isDone ? 'Selesai' : 'Draft Berjalan',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isDone
                                    ? const Color(0xFF166534)
                                    : const Color(0xFF92400E),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${IdFormatters.dateTimeShort(DateTime.fromMillisecondsSinceEpoch(s.session.sessionDate))} • Cakupan: ${s.session.roomFilter ?? 'Seluruh Rumah'} • Oleh: ${s.session.authorName}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: progress,
                        borderRadius: BorderRadius.circular(6),
                        minHeight: 7,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Diperiksa: ${s.checkedItems}/${s.totalItems} aset',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            s.discrepancyCount == 0
                                ? 'Semua sesuai'
                                : '${s.discrepancyCount} temuan selisih/kondisi',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: s.discrepancyCount == 0
                                  ? const Color(0xFF15803D)
                                  : theme.colorScheme.error,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class OpnameWorksheetScreen extends ConsumerWidget {
  final String sessionId;
  final String sessionTitle;

  const OpnameWorksheetScreen({
    super.key,
    required this.sessionId,
    required this.sessionTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(assetRepositoryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(sessionTitle),
        actions: [
          TextButton.icon(
            onPressed: () async {
              await repo.completeSession(sessionId);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Sesi Stock Opname ditandai selesai!'),
                  ),
                );
                Navigator.pop(context);
              }
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Selesai'),
          ),
        ],
      ),
      body: StreamBuilder<List<OpnameItemWithAsset>>(
        stream: repo.watchSessionItems(sessionId),
        builder: (context, snap) {
          final rows = snap.data ?? const <OpnameItemWithAsset>[];
          if (rows.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Tidak ada aset dalam cakupan ruangan ini. Tambahkan aset terlebih dahulu di tab Daftar Aset.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: rows.length,
            itemBuilder: (context, idx) {
              final row = rows[idx];
              final item = row.item;
              final asset = row.asset;
              final diff = row.variance;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: item.isChecked
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outlineVariant,
                    width: item.isChecked ? 1.4 : 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: item.isChecked,
                            onChanged: (v) {
                              repo.updateOpnameItem(
                                itemId: item.id,
                                actualQty: item.actualQty,
                                condition: item.condition,
                                isChecked: v ?? false,
                              );
                            },
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  asset.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  '${asset.roomLocation} • Seharusnya: ${item.expectedQty} unit',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: diff == 0
                                  ? const Color(0xFFDCFCE7)
                                  : const Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              diff == 0
                                  ? 'Sesuai'
                                  : (diff > 0
                                        ? 'Lebih +$diff'
                                        : 'Kurang $diff'),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: diff == 0
                                    ? const Color(0xFF15803D)
                                    : const Color(0xFFB91C1C),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      Row(
                        children: [
                          const Text(
                            'Fisik Aktual:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filledTonal(
                            visualDensity: VisualDensity.compact,
                            onPressed: item.actualQty > 0
                                ? () {
                                    repo.updateOpnameItem(
                                      itemId: item.id,
                                      actualQty: item.actualQty - 1,
                                      condition: item.condition,
                                      isChecked: true,
                                    );
                                  }
                                : null,
                            icon: const Icon(Icons.remove, size: 16),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              '${item.actualQty}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          IconButton.filledTonal(
                            visualDensity: VisualDensity.compact,
                            onPressed: () {
                              repo.updateOpnameItem(
                                itemId: item.id,
                                actualQty: item.actualQty + 1,
                                condition: item.condition,
                                isChecked: true,
                              );
                            },
                            icon: const Icon(Icons.add, size: 16),
                          ),
                          const Spacer(),
                          DropdownButton<String>(
                            value:
                                AssetRepository.conditionLabels.containsKey(
                                  item.condition,
                                )
                                ? item.condition
                                : 'baik',
                            underline: const SizedBox.shrink(),
                            items: AssetRepository.conditionLabels.entries
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e.key,
                                    child: Text(
                                      e.value,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                repo.updateOpnameItem(
                                  itemId: item.id,
                                  actualQty: item.actualQty,
                                  condition: val,
                                  isChecked: true,
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ConditionBadge extends StatelessWidget {
  final String condition;

  const _ConditionBadge({required this.condition});

  @override
  Widget build(BuildContext context) {
    final (bg, fg, label) = switch (condition) {
      'perlu_perbaikan' => (
        const Color(0xFFFEF3C7),
        const Color(0xFF92400E),
        'Perlu Perbaikan',
      ),
      'rusak' => (
        const Color(0xFFFEE2E2),
        const Color(0xFFB91C1C),
        'Rusak',
      ),
      'hilang' => (
        const Color(0xFFF3E8FF),
        const Color(0xFF6B21A8),
        'Hilang',
      ),
      _ => (const Color(0xFFDCFCE7), const Color(0xFF15803D), 'Baik'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
