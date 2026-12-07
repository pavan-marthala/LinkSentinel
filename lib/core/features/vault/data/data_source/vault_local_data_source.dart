import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../database/app_database.dart';
import '../../../../security/secure_key_store.dart';

/// Direct gateway to Drift [AppDatabase] and [SecureKeyStore].
@lazySingleton
class VaultLocalDataSource {
  VaultLocalDataSource(this._db, this._secureKeyStore);

  final AppDatabase _db;
  final SecureKeyStore _secureKeyStore;

  Future<UserPreferencesTableData> getPreferences() => _db.getPreferences();

  Future<void> savePreferences(UserPreferencesTableCompanion prefs) =>
      _db.savePreferences(prefs);

  Future<String?> getVirusTotalApiKey() =>
      _secureKeyStore.getVirusTotalApiKey();

  Future<void> saveVirusTotalApiKey(String? key) =>
      _secureKeyStore.saveVirusTotalApiKey(key);

  Future<List<InspectionHistoryTableData>> getHistory({int limit = 100}) =>
      _db.getHistory(limit: limit);

  Future<void> insertHistory(InspectionHistoryTableCompanion entry) =>
      _db.insertHistory(entry);

  Future<void> deleteHistoryById(String id) => _db.deleteHistoryById(id);

  Future<void> clearHistory() => _db.clearHistory();

  Future<List<CustomRulesTableData>> getCustomRules() => _db.getCustomRules();

  Future<void> upsertCustomRule(CustomRulesTableCompanion rule) =>
      _db.upsertCustomRule(rule);

  Future<void> replaceAllCustomRules(List<CustomRulesTableCompanion> rules) =>
      _db.replaceAllCustomRules(rules);

  Future<void> deleteCustomRule(String id) => _db.deleteCustomRule(id);

  Future<List<DomainAutomationsTableData>> getAutomations() =>
      _db.getAutomations();

  Future<void> upsertAutomation(DomainAutomationsTableCompanion item) =>
      _db.upsertAutomation(item);

  Future<void> replaceAllAutomations(
    List<DomainAutomationsTableCompanion> items,
  ) => _db.replaceAllAutomations(items);

  Future<void> deleteAutomation(String id) => _db.deleteAutomation(id);

  Future<CachedRulesetsTableData?> getCachedRuleset(String key) =>
      _db.getCachedRuleset(key);

  Future<void> saveCachedRuleset({
    required String key,
    required String jsonContent,
    required int providerCount,
  }) {
    return _db.upsertCachedRuleset(
      CachedRulesetsTableCompanion(
        key: Value(key),
        jsonContent: Value(jsonContent),
        providerCount: Value(providerCount),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> deleteCachedRuleset(String key) => _db.deleteCachedRuleset(key);
}
