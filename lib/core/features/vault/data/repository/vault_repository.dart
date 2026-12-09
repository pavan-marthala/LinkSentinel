import 'dart:convert';
import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../inspector/data/data_source/platform_bridge.dart';
import '../../../inspector/data/model/inspection_models.dart';
import '../data_source/vault_local_data_source.dart';
import '../mapper/vault_mappers.dart';
import '../model/vault_models.dart';

class RulesetUpdateResult {
  const RulesetUpdateResult({
    required this.success,
    required this.message,
    this.providerCount = 0,
  });

  final bool success;
  final String message;
  final int providerCount;
}

@lazySingleton
class VaultRepository {
  VaultRepository(this._local, this._platformBridge);

  static const String clearUrlsKey = 'clearurls';
  static const String defaultClearUrlsEndpoint =
      'https://rules2.clearurls.xyz/data.min.json';

  final VaultLocalDataSource _local;
  final IPlatformBridge _platformBridge;

  // ── Platform Role & External Browser ─────────────────────────
  Future<bool> isDefaultBrowser() => _platformBridge.isDefaultBrowser();

  Future<bool> requestDefaultBrowserRole() =>
      _platformBridge.requestDefaultBrowserRole();

  Future<bool> openExternalUrl(String url) =>
      _platformBridge.openExternalUrl(url);

  Future<List<HandoffTarget>> getInstalledBrowsers() async {
    final targets = await _platformBridge.getAvailableTargets(
      'https://example.com',
    );
    return targets.where((t) => t.isBrowser).toList();
  }

  // ── Preferences & Secure API Key ─────────────────────────────
  Future<AppPreferencesData> getPreferences() async {
    final row = await _local.getPreferences();
    final vtKey = await _local.getVirusTotalApiKey();
    return VaultMappers.preferencesFromDb(
      row,
      hasVirusTotalKey: vtKey != null && vtKey.isNotEmpty,
    );
  }

  Future<void> savePreferences(AppPreferencesData prefs) =>
      _local.savePreferences(VaultMappers.preferencesToDb(prefs));

  Future<String?> getVirusTotalApiKey() => _local.getVirusTotalApiKey();

  Future<void> saveVirusTotalApiKey(String? apiKey) =>
      _local.saveVirusTotalApiKey(apiKey);

  // ── Inspection History ───────────────────────────────────────
  Future<List<InspectionHistoryEntry>> getHistory({int limit = 100}) async {
    final rows = await _local.getHistory(limit: limit);
    return rows.map(VaultMappers.historyFromDb).toList();
  }

  Future<void> recordHistory(InspectionHistoryEntry entry) =>
      _local.insertHistory(VaultMappers.historyToDb(entry));

  Future<void> deleteHistoryById(String id) => _local.deleteHistoryById(id);

  Future<void> clearHistory() => _local.clearHistory();

  // ── Custom Rules ─────────────────────────────────────────────
  Future<List<CustomRule>> getCustomRules() async {
    final rows = await _local.getCustomRules();
    return rows.map(VaultMappers.customRuleFromDb).toList();
  }

  Future<void> saveCustomRule(CustomRule rule) =>
      _local.upsertCustomRule(VaultMappers.customRuleToDb(rule));

  Future<void> deleteCustomRule(String id) => _local.deleteCustomRule(id);

  // ── Per-Domain Automations ───────────────────────────────────
  Future<List<DomainAutomation>> getAutomations() async {
    final rows = await _local.getAutomations();
    return rows.map(VaultMappers.automationFromDb).toList();
  }

  Future<void> saveAutomation(DomainAutomation item) async {
    final normalizedDomain = normalizeAutomationDomain(item.domain);
    final normalizedItem = item.copyWith(domain: normalizedDomain);
    final existing = await _local.getAutomations();
    for (final row in existing) {
      if (row.domain.trim().toLowerCase() == normalizedDomain &&
          row.id != normalizedItem.id) {
        await _local.deleteAutomation(row.id);
      }
    }
    await _local.upsertAutomation(VaultMappers.automationToDb(normalizedItem));
  }

  /// Normalizes a domain or pasted URL (e.g. `https://Google.com/path` -> `google.com`).
  static String normalizeAutomationDomain(String raw) {
    var trimmed = raw.trim().toLowerCase();
    if (trimmed.isEmpty) return '';
    if (trimmed.contains('://')) {
      final parsed = Uri.tryParse(trimmed);
      if (parsed != null && parsed.host.isNotEmpty) {
        trimmed = parsed.host.toLowerCase();
      }
    } else if (trimmed.contains('/')) {
      trimmed = trimmed.split('/').first;
    }
    return trimmed.replaceAll(RegExp(r'\.+$'), '');
  }

  Future<void> deleteAutomation(String id) => _local.deleteAutomation(id);

  // ── Cached Rulesets ──────────────────────────────────────────
  Future<String?> getCachedClearUrlsJson() async {
    final row = await _local.getCachedRuleset(clearUrlsKey);
    return row?.jsonContent;
  }

  Future<RulesetCacheInfo> getClearUrlsCacheInfo() async {
    final row = await _local.getCachedRuleset(clearUrlsKey);
    if (row == null) {
      return const RulesetCacheInfo(
        key: clearUrlsKey,
        providerCount: 0,
        updatedAt: null,
        isCustomCached: false,
      );
    }
    return RulesetCacheInfo(
      key: row.key,
      providerCount: row.providerCount,
      updatedAt: row.updatedAt,
      isCustomCached: true,
    );
  }

  Future<void> resetClearUrlsToBundled() =>
      _local.deleteCachedRuleset(clearUrlsKey);

  Future<RulesetUpdateResult> updateClearUrlsFromUpstream({
    String endpoint = defaultClearUrlsEndpoint,
  }) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.getUrl(Uri.parse(endpoint));
      final response = await request.close();
      if (response.statusCode != 200) {
        return RulesetUpdateResult(
          success: false,
          message: 'Upstream returned HTTP ${response.statusCode}.',
        );
      }
      final body = await utf8.decodeStream(response);
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      final providers = decoded['providers'] as Map<String, dynamic>?;
      if (providers == null || providers.isEmpty) {
        return const RulesetUpdateResult(
          success: false,
          message: 'Downloaded JSON does not contain ClearURLs providers.',
        );
      }

      await _local.saveCachedRuleset(
        key: clearUrlsKey,
        jsonContent: body,
        providerCount: providers.length,
      );

      return RulesetUpdateResult(
        success: true,
        message: 'Updated ${providers.length} ClearURLs providers locally.',
        providerCount: providers.length,
      );
    } catch (e) {
      return RulesetUpdateResult(
        success: false,
        message: 'Failed to update ruleset: $e',
      );
    } finally {
      client.close(force: true);
    }
  }

  // ── SAF File Backup & Restore (Excludes Secret API Keys) ─────
  Future<String> buildBackupJson() async {
    final prefs = await getPreferences();
    final rules = await getCustomRules();
    final automations = await getAutomations();

    final payload = {
      'version': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'preferences': prefs.toBackupJson(),
      'customRules': rules.map((r) => r.toJson()).toList(),
      'automations': automations.map((a) => a.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<bool> exportBackupToFile() async {
    final jsonContent = await buildBackupJson();
    final dateTag = DateTime.now().toIso8601String().split('T').first;
    return _platformBridge.exportBackupFile(
      suggestedName: 'linksentinel-backup-$dateTag.json',
      jsonContent: jsonContent,
    );
  }

  Future<bool> importBackupFromFile() async {
    final raw = await _platformBridge.importBackupFile();
    if (raw == null || raw.trim().isEmpty) return false;
    await importBackupJson(raw);
    return true;
  }

  Future<void> importBackupJson(String rawJson) async {
    final map = jsonDecode(rawJson) as Map<String, dynamic>;
    final prefsMap = map['preferences'] as Map<String, dynamic>?;
    if (prefsMap != null) {
      final current = await getPreferences();
      final themeStr = prefsMap['themeMode'] as String?;
      final mode = themeStr != null
          ? ThemeMode.values.firstWhere(
              (m) => m.name == themeStr,
              orElse: () => current.themeMode,
            )
          : current.themeMode;
      await savePreferences(
        current.copyWith(
          applyClearUrls: prefsMap['applyClearUrls'] as bool?,
          unwrapWrappers: prefsMap['unwrapWrappers'] as bool?,
          autoUnshortenShorteners:
              prefsMap['autoUnshortenShorteners'] as bool?,
          themeMode: mode,
        ),
      );
    }

    final rawRules = map['customRules'] as List<dynamic>?;
    if (rawRules != null) {
      final rules = rawRules
          .whereType<Map<String, dynamic>>()
          .map(CustomRule.fromJson)
          .map(VaultMappers.customRuleToDb)
          .toList();
      await _local.replaceAllCustomRules(rules);
    }

    final rawAutomations = map['automations'] as List<dynamic>?;
    if (rawAutomations != null) {
      final items = rawAutomations
          .whereType<Map<String, dynamic>>()
          .map(DomainAutomation.fromJson)
          .map(VaultMappers.automationToDb)
          .toList();
      await _local.replaceAllAutomations(items);
    }
  }
}
