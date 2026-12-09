import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:link_sentinel/core/database/app_database.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/local_inspection_engine.dart';
import 'package:link_sentinel/core/features/inspector/data/data_source/platform_bridge.dart';
import 'package:link_sentinel/core/features/inspector/data/model/inspection_models.dart';
import 'package:link_sentinel/core/features/vault/data/data_source/vault_local_data_source.dart';
import 'package:link_sentinel/core/features/vault/data/model/vault_models.dart';
import 'package:link_sentinel/core/features/vault/data/repository/vault_repository.dart';
import 'package:link_sentinel/core/security/secure_key_store.dart';
import 'package:material_ui/material_ui.dart';

class _InMemoryPlatformBridge implements IPlatformBridge {
  String? exportedJson;

  @override
  Future<void> dismissSheet() async {}

  @override
  Future<bool> exportBackupFile({
    required String suggestedName,
    required String jsonContent,
  }) async {
    exportedJson = jsonContent;
    return true;
  }

  @override
  Future<List<HandoffTarget>> getAvailableTargets(String url) async => const [];

  @override
  Future<String?> getInitialUrl() async => null;

  @override
  Future<String?> importBackupFile() async => exportedJson;

  @override
  Future<bool> isDefaultBrowser() async => false;

  @override
  Stream<String> get onNewUrl => const Stream.empty();

  @override
  Future<bool> openExternalUrl(String url) async => true;

  @override
  Future<bool> openInTarget(String url, HandoffTarget target) async => true;

  @override
  Future<bool> requestDefaultBrowserRole() async => false;

  @override
  Future<void> shareUrl(String url) async {}
}

class _FakeSecureStorage extends FlutterSecureStorage {
  final Map<String, String> _map = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => _map[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      _map.remove(key);
    } else {
      _map[key] = value;
    }
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _map.remove(key);
  }
}

void main() {
  late AppDatabase db;
  late SecureKeyStore secureKeyStore;
  late _InMemoryPlatformBridge bridge;
  late VaultRepository vaultRepo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    secureKeyStore = SecureKeyStore.withStorage(_FakeSecureStorage());
    bridge = _InMemoryPlatformBridge();
    vaultRepo = VaultRepository(
      VaultLocalDataSource(db, secureKeyStore),
      bridge,
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('CustomRulesEngine matches host and regex rules', () {
    const rules = [
      CustomRule(id: '1', name: 'Evil Host', pattern: 'evil.example'),
      CustomRule(
        id: '2',
        name: 'Token Leak',
        pattern: r'secret_token=[a-z0-9]+',
        isRegex: true,
      ),
      CustomRule(
        id: '3',
        name: 'Disabled Rule',
        pattern: 'sub.evil.example',
        enabled: false,
      ),
    ];

    final matches = CustomRulesEngine.evaluate(
      url: 'https://sub.evil.example/path?secret_token=abc123',
      host: 'sub.evil.example',
      rules: rules,
    );
    expect(matches.length, 2);
    expect(matches[0], contains('Evil Host'));
    expect(matches[1], contains('Token Leak'));
  });

  test('AutomationMatcher matches domain and subdomains', () {
    const automations = [
      DomainAutomation(
        id: 'a1',
        domain: 'youtube.com',
        action: AutomationAction.openTarget,
        targetPackage: 'com.google.android.youtube',
        autoOpen: true,
      ),
    ];

    final hit = AutomationMatcher.match('m.youtube.com', automations);
    expect(hit, isNotNull);
    expect(hit!.action, AutomationAction.openTarget);
    expect(hit.autoOpen, isTrue);
    expect(AutomationMatcher.match('example.com', automations), isNull);
  });

  test(
    'VaultRepository persists Drift history, secure API key, and SAF backup',
    () async {
      await vaultRepo.saveVirusTotalApiKey('secret-vt-key');
      final prefs = await vaultRepo.getPreferences();
      expect(prefs.hasVirusTotalKey, isTrue);

      await vaultRepo.savePreferences(
        prefs.copyWith(
          applyClearUrls: false,
          autoUnshortenShorteners: true,
          themeMode: ThemeMode.dark,
        ),
      );
      await vaultRepo.saveCustomRule(
        const CustomRule(id: 'r1', name: 'Test', pattern: 'bad.test'),
      );
      await vaultRepo.saveAutomation(
        const DomainAutomation(
          id: 'a1',
          domain: 'blocked.test',
          action: AutomationAction.block,
        ),
      );
      await vaultRepo.recordHistory(
        InspectionHistoryEntry(
          id: 'h1',
          originalUrl: 'https://bit.ly/1',
          activeUrl: 'https://example.com',
          riskLevel: RiskLevel.low,
          timestamp: DateTime(2026, 12, 7),
        ),
      );

      final exportedOk = await vaultRepo.exportBackupToFile();
      expect(exportedOk, isTrue);
      expect(bridge.exportedJson, isNotNull);
      // Secret API key MUST NEVER be included in JSON backup.
      expect(bridge.exportedJson, isNot(contains('secret-vt-key')));

      // Clear DB and restore via SAF import.
      await vaultRepo.deleteCustomRule('r1');
      await vaultRepo.deleteAutomation('a1');
      final importedOk = await vaultRepo.importBackupFromFile();
      expect(importedOk, isTrue);

      final restoredPrefs = await vaultRepo.getPreferences();
      final restoredRules = await vaultRepo.getCustomRules();
      final restoredAuto = await vaultRepo.getAutomations();
      final history = await vaultRepo.getHistory();

      expect(restoredPrefs.applyClearUrls, isFalse);
      expect(restoredPrefs.autoUnshortenShorteners, isTrue);
      expect(restoredPrefs.themeMode, ThemeMode.dark);
      expect(restoredRules.single.pattern, 'bad.test');
      expect(restoredAuto.single.domain, 'blocked.test');
      expect(history.single.activeUrl, 'https://example.com');

      // Saving a second automation for the same domain (with scheme/case) replaces the duplicate.
      await vaultRepo.saveAutomation(
        DomainAutomation(
          id: 'a2',
          domain: 'https://Blocked.Test/path',
          action: AutomationAction.openTarget,
          targetPackage: 'com.sec.android.app.sbrowser',
          targetLabel: 'Samsung Internet',
          createdAt: DateTime(2026),
        ),
      );
      final deduped = await vaultRepo.getAutomations();
      expect(deduped.length, 1);
      expect(deduped.single.id, 'a2');
      expect(deduped.single.domain, 'blocked.test');
      expect(deduped.single.targetPackage, 'com.sec.android.app.sbrowser');
    },
  );
}
