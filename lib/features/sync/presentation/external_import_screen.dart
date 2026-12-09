import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../assets/data/asset_repository.dart';
import '../../vehicles/data/vehicle_repository.dart';
import '../domain/external_import_service.dart';
import 'sync_screen.dart';

class ExternalImportScreen extends ConsumerStatefulWidget {
  const ExternalImportScreen({super.key});

  @override
  ConsumerState<ExternalImportScreen> createState() =>
      _ExternalImportScreenState();
}

class _ExternalImportScreenState extends ConsumerState<ExternalImportScreen> {
  ImportScope _scope = ImportScope.all;
  final _jsonCtrl = TextEditingController();
  ImportPreviewResult? _preview;
  String _status = '';
  bool _busy = false;

  @override
  void dispose() {
    _jsonCtrl.dispose();
    super.dispose();
  }

  ExternalImportService _service() {
    return ExternalImportService(
      db: ref.read(appDatabaseProvider),
      hlc: ref.read(hlcClockProvider),
      mergeEngine: ref.read(mergeEngineProvider),
    );
  }

  Future<void> _copyPrompt() async {
    final prompt = ExternalImportService.buildAiConversionPrompt(_scope);
    await Clipboard.setData(ClipboardData(text: prompt));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Prompt AI disalin! Tempel ke ChatGPT/Gemini bersama file ekspor aplikasi lama Anda.',
        ),
      ),
    );
  }

  Future<void> _pasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (data?.text != null && data!.text!.isNotEmpty) {
      setState(() {
        _jsonCtrl.text = data.text!;
        _preview = null;
      });
      await _runPreview();
    }
  }

  Future<void> _pickFile() async {
    final res = await FilePicker.pickFiles();
    final path = res.isEmpty ? null : res.first.path;
    if (path == null) return;
    final text = await File(path).readAsString();
    setState(() {
      _jsonCtrl.text = text;
      _preview = null;
    });
    await _runPreview();
  }

  Future<void> _runPreview() async {
    if (_jsonCtrl.text.trim().isEmpty) return;
    setState(() {
      _busy = true;
      _status = '';
    });
    try {
      final preview = await _service().parseAndPreview(
        rawInput: _jsonCtrl.text,
        profile: ref.read(deviceProfileProvider),
      );
      setState(() {
        _preview = preview;
        _status = preview.totalItems == 0
            ? 'Tidak ada data yang ditemukan di JSON tersebut.'
            : 'Siap diimpor: ${preview.totalItems} data ditemukan.';
      });
    } catch (e) {
      setState(() {
        _preview = null;
        _status = 'Format JSON gagal dibaca: $e';
      });
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _commit() async {
    final p = _preview;
    if (p == null) return;
    setState(() => _busy = true);
    try {
      final merged = await _service().commitImport(
        preview: p,
        profile: ref.read(deviceProfileProvider),
      );
      await ref.read(vehicleRepositoryProvider).recomputeAllVehiclesAfterSync();
      await ref.read(assetRepositoryProvider).reconcileAssetsAfterSync();
      if (!mounted) return;
      setState(() {
        _preview = null;
        _jsonCtrl.clear();
        _status = 'Impor selesai! ${merged.summary()}';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Impor berhasil: ${merged.summary()}')),
      );
    } catch (e) {
      setState(() => _status = 'Impor gagal: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final promptText = ExternalImportService.buildAiConversionPrompt(_scope);

    return Scaffold(
      appBar: AppBar(title: const Text('Impor dari Aplikasi Lain (AI)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Step 1: Copy AI Conversion Prompt
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Langkah 1: Salin Prompt untuk AI Chat',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Pilih jenis data, salin prompt ini, lalu kirim ke ChatGPT / Gemini / Claude bersama file CSV/Excel/JSON dari aplikasi lama Anda.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ChoiceChip(
                        label: const Text('Semua'),
                        selected: _scope == ImportScope.all,
                        onSelected: (_) =>
                            setState(() => _scope = ImportScope.all),
                      ),
                      ChoiceChip(
                        label: const Text('Keuangan'),
                        selected: _scope == ImportScope.finance,
                        onSelected: (_) =>
                            setState(() => _scope = ImportScope.finance),
                      ),
                      ChoiceChip(
                        label: const Text('Aset'),
                        selected: _scope == ImportScope.assets,
                        onSelected: (_) =>
                            setState(() => _scope = ImportScope.assets),
                      ),
                      ChoiceChip(
                        label: const Text('Kendaraan'),
                        selected: _scope == ImportScope.vehicles,
                        onSelected: (_) =>
                            setState(() => _scope = ImportScope.vehicles),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    constraints: const BoxConstraints(maxHeight: 110),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SingleChildScrollView(
                      child: Text(
                        promptText,
                        style: const TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: _copyPrompt,
                    icon: const Icon(Icons.copy_all_rounded),
                    label: const Text('Salin Prompt AI'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Step 2: Paste or Pick JSON
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Langkah 2: Masukkan JSON Hasil AI',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _busy ? null : _pasteClipboard,
                          icon: const Icon(Icons.content_paste_rounded),
                          label: const Text('Tempel JSON'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _busy ? null : _pickFile,
                          icon: const Icon(Icons.file_open_outlined),
                          label: const Text('Pilih File .json'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _jsonCtrl,
                    maxLines: 6,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Tempel hasil JSON dari ChatGPT / Gemini di sini...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _runPreview,
                    icon: const Icon(Icons.preview_outlined),
                    label: const Text('Periksa & Pratinjau'),
                  ),
                ],
              ),
            ),
          ),

          if (_busy)
            const Padding(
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

          if (_preview != null) ...[
            const SizedBox(height: 12),
            Card(
              elevation: 0,
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Pratinjau Data Siap Impor',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '• Transaksi Keuangan: ${_preview!.transactions.length}\n'
                      '• Dompet Baru: ${_preview!.newWalletNames.length}${_preview!.newWalletNames.isNotEmpty ? ' (${_preview!.newWalletNames.join(', ')})' : ''}\n'
                      '• Aset Rumah: ${_preview!.assets.length}\n'
                      '• Kendaraan: ${_preview!.vehicles.length}\n'
                      '• Catatan BBM / Servis: ${_preview!.vehicleLogs.length}',
                      style: const TextStyle(fontSize: 12.5),
                    ),
                    if (_preview!.warnings.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        'Peringatan (${_preview!.warnings.length}): ${_preview!.warnings.take(3).join(' | ')}',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _busy || _preview!.totalItems == 0
                          ? null
                          : _commit,
                      icon: const Icon(Icons.download_done_rounded),
                      label: const Text('Impor Sekarang'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
