import 'package:drift/drift.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../database/app_database.dart';
import '../../../inspector/data/model/inspection_models.dart';
import '../model/vault_models.dart';

class VaultMappers {
  static AppPreferencesData preferencesFromDb(
    UserPreferencesTableData row, {
    required bool hasVirusTotalKey,
  }) {
    final mode = ThemeMode.values.firstWhere(
      (m) => m.name == row.themeMode,
      orElse: () => ThemeMode.system,
    );
    return AppPreferencesData(
      applyClearUrls: row.applyClearUrls,
      unwrapWrappers: row.unwrapWrappers,
      autoUnshortenShorteners: row.autoUnshortenShorteners,
      themeMode: mode,
      hasVirusTotalKey: hasVirusTotalKey,
    );
  }

  static UserPreferencesTableCompanion preferencesToDb(
    AppPreferencesData data,
  ) {
    return UserPreferencesTableCompanion(
      id: const Value(1),
      applyClearUrls: Value(data.applyClearUrls),
      unwrapWrappers: Value(data.unwrapWrappers),
      autoUnshortenShorteners: Value(data.autoUnshortenShorteners),
      themeMode: Value(data.themeMode.name),
    );
  }

  static InspectionHistoryEntry historyFromDb(InspectionHistoryTableData row) {
    final level = RiskLevel.values.firstWhere(
      (l) => l.name == row.riskLevel,
      orElse: () => RiskLevel.low,
    );
    return InspectionHistoryEntry(
      id: row.id,
      originalUrl: row.originalUrl,
      activeUrl: row.activeUrl,
      riskLevel: level,
      timestamp: row.inspectedAt,
    );
  }

  static InspectionHistoryTableCompanion historyToDb(
    InspectionHistoryEntry entry,
  ) {
    return InspectionHistoryTableCompanion(
      id: Value(entry.id),
      originalUrl: Value(entry.originalUrl),
      activeUrl: Value(entry.activeUrl),
      riskLevel: Value(entry.riskLevel.name),
      inspectedAt: Value(entry.timestamp),
    );
  }

  static CustomRule customRuleFromDb(CustomRulesTableData row) {
    return CustomRule(
      id: row.id,
      name: row.name,
      pattern: row.pattern,
      isRegex: row.isRegex,
      enabled: row.enabled,
      createdAt: row.createdAt,
    );
  }

  static CustomRulesTableCompanion customRuleToDb(CustomRule rule) {
    return CustomRulesTableCompanion(
      id: Value(rule.id),
      name: Value(rule.name),
      pattern: Value(rule.pattern),
      isRegex: Value(rule.isRegex),
      enabled: Value(rule.enabled),
      createdAt: Value(rule.createdAt ?? DateTime.now()),
    );
  }

  static DomainAutomation automationFromDb(DomainAutomationsTableData row) {
    return DomainAutomation(
      id: row.id,
      domain: row.domain,
      action: row.action == 'openTarget'
          ? AutomationAction.openTarget
          : AutomationAction.block,
      targetPackage: row.targetPackage,
      targetLabel: row.targetLabel,
      autoOpen: row.autoOpen,
      enabled: row.enabled,
      createdAt: row.createdAt,
    );
  }

  static DomainAutomationsTableCompanion automationToDb(DomainAutomation item) {
    return DomainAutomationsTableCompanion(
      id: Value(item.id),
      domain: Value(item.domain),
      action: Value(item.action.name),
      targetPackage: Value(item.targetPackage),
      targetLabel: Value(item.targetLabel),
      autoOpen: Value(item.autoOpen),
      enabled: Value(item.enabled),
      createdAt: Value(item.createdAt ?? DateTime.now()),
    );
  }
}
