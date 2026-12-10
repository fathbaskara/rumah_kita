import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class DeviceProfile {
  final String deviceId;
  final String role; // 'Suami' | 'Istri'
  final String displayName;
  final String pairingCode;
  final String selectedCityId;
  final double latitude;
  final double longitude;
  final String prayerMethod; // 'kemenag' | 'singapore' | 'mwl' | 'umm_al_qura' | 'isna'
  final int ihtiyathMinutes;
  final bool hasSelectedRole;

  const DeviceProfile({
    required this.deviceId,
    required this.role,
    required this.displayName,
    required this.pairingCode,
    required this.selectedCityId,
    required this.latitude,
    required this.longitude,
    required this.prayerMethod,
    required this.ihtiyathMinutes,
    this.hasSelectedRole = false,
  });

  DeviceProfile copyWith({
    String? deviceId,
    String? role,
    String? displayName,
    String? pairingCode,
    String? selectedCityId,
    double? latitude,
    double? longitude,
    String? prayerMethod,
    int? ihtiyathMinutes,
    bool? hasSelectedRole,
  }) {
    return DeviceProfile(
      deviceId: deviceId ?? this.deviceId,
      role: role ?? this.role,
      displayName: displayName ?? this.displayName,
      pairingCode: pairingCode ?? this.pairingCode,
      selectedCityId: selectedCityId ?? this.selectedCityId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      prayerMethod: prayerMethod ?? this.prayerMethod,
      ihtiyathMinutes: ihtiyathMinutes ?? this.ihtiyathMinutes,
      hasSelectedRole: hasSelectedRole ?? this.hasSelectedRole,
    );
  }
}

class DeviceProfileStore {
  static const _kDeviceId = 'rk_device_id';
  static const _kRole = 'rk_role';
  static const _kDisplayName = 'rk_display_name';
  static const _kPairingCode = 'rk_pairing_code';
  static const _kCityId = 'rk_prayer_city_id';
  static const _kLat = 'rk_prayer_lat';
  static const _kLng = 'rk_prayer_lng';
  static const _kPrayerMethod = 'rk_prayer_method';
  static const _kIhtiyath = 'rk_prayer_ihtiyath';
  static const _kHasSelectedRole = 'rk_has_selected_role';

  final SharedPreferences _prefs;

  DeviceProfileStore(this._prefs);

  DeviceProfile load() {
    var deviceId = _prefs.getString(_kDeviceId);
    if (deviceId == null || deviceId.isEmpty) {
      deviceId = 'hp_${const Uuid().v4().replaceAll('-', '').substring(0, 8)}';
      _prefs.setString(_kDeviceId, deviceId);
    }
    final role = _prefs.getString(_kRole) ?? 'Suami';
    final displayName = _prefs.getString(_kDisplayName) ?? role;
    final pairingCode = _prefs.getString(_kPairingCode) ?? '778899';
    final cityId = _prefs.getString(_kCityId) ?? 'jakarta';
    final lat = _prefs.getDouble(_kLat) ?? -6.2088;
    final lng = _prefs.getDouble(_kLng) ?? 106.8456;
    final method = _prefs.getString(_kPrayerMethod) ?? 'kemenag';
    final ihtiyath = _prefs.getInt(_kIhtiyath) ?? 2;
    final hasSelectedRole = _prefs.getBool(_kHasSelectedRole) ?? false;

    return DeviceProfile(
      deviceId: deviceId,
      role: role,
      displayName: displayName,
      pairingCode: pairingCode,
      selectedCityId: cityId,
      latitude: lat,
      longitude: lng,
      prayerMethod: method,
      ihtiyathMinutes: ihtiyath,
      hasSelectedRole: hasSelectedRole,
    );
  }

  Future<DeviceProfile> save(DeviceProfile profile) async {
    await _prefs.setString(_kDeviceId, profile.deviceId);
    await _prefs.setString(_kRole, profile.role);
    await _prefs.setString(_kDisplayName, profile.displayName);
    await _prefs.setString(_kPairingCode, profile.pairingCode);
    await _prefs.setString(_kCityId, profile.selectedCityId);
    await _prefs.setDouble(_kLat, profile.latitude);
    await _prefs.setDouble(_kLng, profile.longitude);
    await _prefs.setString(_kPrayerMethod, profile.prayerMethod);
    await _prefs.setInt(_kIhtiyath, profile.ihtiyathMinutes);
    await _prefs.setBool(_kHasSelectedRole, profile.hasSelectedRole);
    return profile;
  }
}
