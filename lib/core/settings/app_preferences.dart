import 'package:shared_preferences/shared_preferences.dart';

class AppPreferencesData {
  const AppPreferencesData({
    this.applyClearUrls = true,
    this.autoUnshortenShorteners = false,
  });

  final bool applyClearUrls;
  final bool autoUnshortenShorteners;

  AppPreferencesData copyWith({
    bool? applyClearUrls,
    bool? autoUnshortenShorteners,
  }) {
    return AppPreferencesData(
      applyClearUrls: applyClearUrls ?? this.applyClearUrls,
      autoUnshortenShorteners:
          autoUnshortenShorteners ?? this.autoUnshortenShorteners,
    );
  }
}

class AppPreferencesStore {
  static const _keyClearUrls = 'apply_clear_urls';
  static const _keyAutoUnshorten = 'auto_unshorten_shorteners';

  Future<AppPreferencesData> load() async {
    final prefs = await SharedPreferences.getInstance();
    return AppPreferencesData(
      applyClearUrls: prefs.getBool(_keyClearUrls) ?? true,
      autoUnshortenShorteners: prefs.getBool(_keyAutoUnshorten) ?? false,
    );
  }

  Future<void> save(AppPreferencesData data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyClearUrls, data.applyClearUrls);
    await prefs.setBool(_keyAutoUnshorten, data.autoUnshortenShorteners);
  }
}
