import 'dart:math' as math;

class HlcParsed {
  final int wallTimeMs;
  final int counter;
  final String nodeId;

  const HlcParsed({
    required this.wallTimeMs,
    required this.counter,
    required this.nodeId,
  });

  String pack() {
    final ts = wallTimeMs.toString().padLeft(15, '0');
    final cnt = counter.toRadixString(16).padLeft(4, '0');
    return '$ts-$cnt-$nodeId';
  }
}

/// Hybrid Logical Clock (HLC) for offline chronological causal ordering
/// between Husband & Wife Android devices even under slight clock drift.
class HlcClock {
  String _nodeId;
  int _lastWallMs;
  int _counter;

  HlcClock({required String nodeId, int? initialWallMs, int initialCounter = 0})
    : _nodeId = _sanitizeNodeId(nodeId),
      _lastWallMs = initialWallMs ?? 0,
      _counter = initialCounter;

  String get nodeId => _nodeId;

  void updateNodeId(String newNodeId) {
    _nodeId = _sanitizeNodeId(newNodeId);
  }

  static String _sanitizeNodeId(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '');
    return cleaned.isEmpty ? 'node0' : cleaned;
  }

  /// Generates a strictly monotonic local HLC timestamp.
  String now([DateTime? physicalNow]) {
    final physicalMs = (physicalNow ?? DateTime.now()).millisecondsSinceEpoch;
    if (physicalMs > _lastWallMs) {
      _lastWallMs = physicalMs;
      _counter = 0;
    } else {
      _counter += 1;
    }
    return HlcParsed(
      wallTimeMs: _lastWallMs,
      counter: _counter,
      nodeId: _nodeId,
    ).pack();
  }

  /// Advances local clock upon receiving a remote HLC string during P2P sync.
  String receive(String remoteHlc, [DateTime? physicalNow]) {
    final remote = tryParse(remoteHlc);
    if (remote == null) {
      return now(physicalNow);
    }
    final physicalMs = (physicalNow ?? DateTime.now()).millisecondsSinceEpoch;
    final maxWall = math.max(
      physicalMs,
      math.max(_lastWallMs, remote.wallTimeMs),
    );

    if (maxWall == _lastWallMs && maxWall == remote.wallTimeMs) {
      _counter = math.max(_counter, remote.counter) + 1;
    } else if (maxWall == _lastWallMs) {
      _counter += 1;
    } else if (maxWall == remote.wallTimeMs) {
      _counter = remote.counter + 1;
    } else {
      _counter = 0;
    }
    _lastWallMs = maxWall;

    return HlcParsed(
      wallTimeMs: _lastWallMs,
      counter: _counter,
      nodeId: _nodeId,
    ).pack();
  }

  /// Restores local HLC high-water mark from existing SQLite max HLC on boot.
  void seedFromExisting(String? maxExistingHlc) {
    if (maxExistingHlc == null || maxExistingHlc.isEmpty) return;
    final parsed = tryParse(maxExistingHlc);
    if (parsed == null) return;
    if (parsed.wallTimeMs > _lastWallMs ||
        (parsed.wallTimeMs == _lastWallMs && parsed.counter > _counter)) {
      _lastWallMs = parsed.wallTimeMs;
      _counter = parsed.counter;
    }
  }

  static HlcParsed? tryParse(String raw) {
    final firstDash = raw.indexOf('-');
    if (firstDash <= 0) return null;
    final secondDash = raw.indexOf('-', firstDash + 1);
    if (secondDash <= firstDash + 1) return null;

    final ts = int.tryParse(raw.substring(0, firstDash));
    final cnt = int.tryParse(
      raw.substring(firstDash + 1, secondDash),
      radix: 16,
    );
    final node = raw.substring(secondDash + 1);
    if (ts == null || cnt == null || node.isEmpty) return null;
    return HlcParsed(wallTimeMs: ts, counter: cnt, nodeId: node);
  }

  static int compare(String a, String b) => a.compareTo(b);
}
