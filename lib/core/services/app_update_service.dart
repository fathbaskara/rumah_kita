import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const String kGitHubReleasesPageUrl =
    'https://github.com/fathbaskara/rumah_kita/releases';
const String kGitHubLatestReleaseApiUrl =
    'https://api.github.com/repos/fathbaskara/rumah_kita/releases/latest';
const String kFallbackAppVersion = '1.3.3';

class AppUpdateCheckResult {
  final String currentVersion;
  final String? latestTag;
  final bool hasUpdate;
  final String releaseUrl;
  final String? apkDownloadUrl;
  final String? releaseNotes;
  final String? errorMessage;

  const AppUpdateCheckResult({
    required this.currentVersion,
    this.latestTag,
    required this.hasUpdate,
    this.releaseUrl = kGitHubReleasesPageUrl,
    this.apkDownloadUrl,
    this.releaseNotes,
    this.errorMessage,
  });
}

class AppUpdateService {
  static const MethodChannel _channel = MethodChannel('id.rumahkita/app_update');

  static Future<String> getCurrentVersion() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return kFallbackAppVersion;
    }
    try {
      final v = await _channel.invokeMethod<String>('getAppVersion');
      if (v != null && v.trim().isNotEmpty) return v.trim();
    } catch (_) {}
    return kFallbackAppVersion;
  }

  static Future<bool> openReleasesPage([String? url]) async {
    final target = (url != null && url.trim().isNotEmpty)
        ? url.trim()
        : kGitHubReleasesPageUrl;
    if (defaultTargetPlatform != TargetPlatform.android) {
      return false;
    }
    try {
      final ok = await _channel.invokeMethod<bool>('openExternalUrl', {
        'url': target,
      });
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Compares two semantic version strings (e.g. "v1.3.2" vs "1.3.1").
  /// Returns >0 if [a] > [b], 0 if equal, <0 if [a] < [b].
  static int compareVersions(String a, String b) {
    List<int> parse(String s) {
      final clean = s.trim().replaceFirst(RegExp(r'^[vV]'), '').split('+').first;
      return clean
          .split('.')
          .map((part) => int.tryParse(part.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0)
          .toList();
    }

    final pa = parse(a);
    final pb = parse(b);
    final len = pa.length > pb.length ? pa.length : pb.length;
    for (var i = 0; i < len; i++) {
      final va = i < pa.length ? pa[i] : 0;
      final vb = i < pb.length ? pb[i] : 0;
      if (va != vb) return va.compareTo(vb);
    }
    return 0;
  }

  /// Parses GitHub Releases `/latest` JSON payload into [AppUpdateCheckResult].
  static AppUpdateCheckResult parseReleaseJson({
    required String body,
    required String currentVersion,
  }) {
    final json = jsonDecode(body) as Map<String, dynamic>;
    final tag = (json['tag_name'] as String?)?.trim() ?? '';
    final htmlUrl =
        (json['html_url'] as String?)?.trim() ?? kGitHubReleasesPageUrl;
    final notes = (json['body'] as String?)?.trim();
    String? apkUrl;

    final assets = json['assets'];
    if (assets is List) {
      for (final item in assets) {
        if (item is Map<String, dynamic>) {
          final name = (item['name'] as String?)?.toLowerCase() ?? '';
          final dl = item['browser_download_url'] as String?;
          if (name.endsWith('.apk') && dl != null && dl.isNotEmpty) {
            apkUrl = dl;
            break;
          }
        }
      }
    }

    final hasUpdate =
        tag.isNotEmpty && compareVersions(tag, currentVersion) > 0;
    return AppUpdateCheckResult(
      currentVersion: currentVersion,
      latestTag: tag.isEmpty ? null : tag,
      hasUpdate: hasUpdate,
      releaseUrl: htmlUrl,
      apkDownloadUrl: apkUrl,
      releaseNotes: notes,
    );
  }

  /// Optional online check against GitHub Releases. Fails gracefully when offline.
  static Future<AppUpdateCheckResult> checkLatestRelease({
    String? currentVersionOverride,
  }) async {
    final current = currentVersionOverride ?? await getCurrentVersion();
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
    try {
      final req = await client
          .getUrl(Uri.parse(kGitHubLatestReleaseApiUrl))
          .timeout(const Duration(seconds: 5));
      req.headers.set('Accept', 'application/vnd.github+json');
      req.headers.set('User-Agent', 'RumahKita-App');
      final res = await req.close().timeout(const Duration(seconds: 5));
      final body = await res
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 5));
      if (res.statusCode != 200) {
        return AppUpdateCheckResult(
          currentVersion: current,
          hasUpdate: false,
          errorMessage:
              'Tidak dapat memeriksa pembaruan (HTTP ${res.statusCode}). Anda tetap dapat membuka halaman rilis secara manual.',
        );
      }
      return parseReleaseJson(body: body, currentVersion: current);
    } on TimeoutException {
      return AppUpdateCheckResult(
        currentVersion: current,
        hasUpdate: false,
        errorMessage:
            'Koneksi timeout. Pastikan internet aktif atau buka halaman rilis langsung.',
      );
    } on SocketException {
      return AppUpdateCheckResult(
        currentVersion: current,
        hasUpdate: false,
        errorMessage:
            'Tidak ada koneksi internet. RumahKita tetap berjalan 100% offline.',
      );
    } catch (_) {
      return AppUpdateCheckResult(
        currentVersion: current,
        hasUpdate: false,
        errorMessage:
            'Gagal memeriksa pembaruan. Anda dapat membuka halaman rilis GitHub secara manual.',
      );
    } finally {
      client.close(force: true);
    }
  }
}
