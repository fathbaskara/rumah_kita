import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../profile/device_profile.dart';
import '../sync/hlc_clock.dart';
import '../../database/app_database.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

class DeviceProfileNotifier extends Notifier<DeviceProfile> {
  late DeviceProfileStore _store;

  @override
  DeviceProfile build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    _store = DeviceProfileStore(prefs);
    return _store.load();
  }

  Future<void> updateProfile(DeviceProfile updated) async {
    state = await _store.save(updated);
    ref.read(hlcClockProvider).updateNodeId(updated.deviceId);
  }
}

final deviceProfileProvider =
    NotifierProvider<DeviceProfileNotifier, DeviceProfile>(
      DeviceProfileNotifier.new,
    );

final hlcClockProvider = Provider<HlcClock>((ref) {
  final profile = ref.read(deviceProfileProvider);
  return HlcClock(nodeId: profile.deviceId);
});
