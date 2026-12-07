import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

/// Encrypted key-value storage for third-party API keys (e.g. VirusTotal).
@lazySingleton
class SecureKeyStore {
  SecureKeyStore()
    : _storage = const FlutterSecureStorage(aOptions: AndroidOptions());

  /// Constructor for testing with a custom [FlutterSecureStorage] instance.
  SecureKeyStore.withStorage(this._storage);

  static const _keyVirusTotalApiKey = 'virustotal_api_key';

  final FlutterSecureStorage _storage;

  Future<String?> getVirusTotalApiKey() async {
    try {
      final value = await _storage.read(key: _keyVirusTotalApiKey);
      return (value == null || value.trim().isEmpty) ? null : value.trim();
    } catch (_) {
      return null;
    }
  }

  Future<void> saveVirusTotalApiKey(String? apiKey) async {
    final trimmed = apiKey?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      await _storage.delete(key: _keyVirusTotalApiKey);
    } else {
      await _storage.write(key: _keyVirusTotalApiKey, value: trimmed);
    }
  }
}
