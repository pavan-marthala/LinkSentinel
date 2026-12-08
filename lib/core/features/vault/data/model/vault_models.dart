import 'package:material_ui/material_ui.dart';

import '../../../inspector/data/model/inspection_models.dart';

enum AppThemeMode { system, light, dark }

class AppPreferencesData {
  const AppPreferencesData({
    this.applyClearUrls = true,
    this.unwrapWrappers = true,
    this.autoUnshortenShorteners = false,
    this.themeMode = ThemeMode.system,
    this.hasVirusTotalKey = false,
  });

  final bool applyClearUrls;
  final bool unwrapWrappers;
  final bool autoUnshortenShorteners;
  final ThemeMode themeMode;
  final bool hasVirusTotalKey;

  AppPreferencesData copyWith({
    bool? applyClearUrls,
    bool? unwrapWrappers,
    bool? autoUnshortenShorteners,
    ThemeMode? themeMode,
    bool? hasVirusTotalKey,
  }) {
    return AppPreferencesData(
      applyClearUrls: applyClearUrls ?? this.applyClearUrls,
      unwrapWrappers: unwrapWrappers ?? this.unwrapWrappers,
      autoUnshortenShorteners:
          autoUnshortenShorteners ?? this.autoUnshortenShorteners,
      themeMode: themeMode ?? this.themeMode,
      hasVirusTotalKey: hasVirusTotalKey ?? this.hasVirusTotalKey,
    );
  }

  Map<String, dynamic> toBackupJson() => {
    'applyClearUrls': applyClearUrls,
    'unwrapWrappers': unwrapWrappers,
    'autoUnshortenShorteners': autoUnshortenShorteners,
    'themeMode': themeMode.name,
  };
}

class InspectionHistoryEntry {
  const InspectionHistoryEntry({
    required this.id,
    required this.originalUrl,
    required this.activeUrl,
    required this.riskLevel,
    required this.timestamp,
  });

  final String id;
  final String originalUrl;
  final String activeUrl;
  final RiskLevel riskLevel;
  final DateTime timestamp;
}

class CustomRule {
  const CustomRule({
    required this.id,
    required this.name,
    required this.pattern,
    this.isRegex = false,
    this.enabled = true,
    this.createdAt,
  });

  final String id;
  final String name;
  final String pattern;
  final bool isRegex;
  final bool enabled;
  final DateTime? createdAt;

  CustomRule copyWith({
    String? name,
    String? pattern,
    bool? isRegex,
    bool? enabled,
  }) {
    return CustomRule(
      id: id,
      name: name ?? this.name,
      pattern: pattern ?? this.pattern,
      isRegex: isRegex ?? this.isRegex,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'pattern': pattern,
    'isRegex': isRegex,
    'enabled': enabled,
    'createdAt': (createdAt ?? DateTime.now()).toIso8601String(),
  };

  factory CustomRule.fromJson(Map<String, dynamic> json) {
    return CustomRule(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Custom Rule',
      pattern: json['pattern'] as String? ?? '',
      isRegex: json['isRegex'] as bool? ?? false,
      enabled: json['enabled'] as bool? ?? true,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? ''),
    );
  }
}

enum AutomationAction { openTarget, block }

class DomainAutomation {
  const DomainAutomation({
    required this.id,
    required this.domain,
    required this.action,
    this.targetPackage,
    this.targetLabel,
    this.autoOpen = false,
    this.enabled = true,
    this.createdAt,
  });

  final String id;
  final String domain;
  final AutomationAction action;
  final String? targetPackage;
  final String? targetLabel;
  final bool autoOpen;
  final bool enabled;
  final DateTime? createdAt;

  DomainAutomation copyWith({
    String? domain,
    AutomationAction? action,
    String? targetPackage,
    String? targetLabel,
    bool? autoOpen,
    bool? enabled,
  }) {
    return DomainAutomation(
      id: id,
      domain: domain ?? this.domain,
      action: action ?? this.action,
      targetPackage: targetPackage ?? this.targetPackage,
      targetLabel: targetLabel ?? this.targetLabel,
      autoOpen: autoOpen ?? this.autoOpen,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'domain': domain,
    'action': action.name,
    'targetPackage': targetPackage,
    'targetLabel': targetLabel,
    'autoOpen': autoOpen,
    'enabled': enabled,
    'createdAt': (createdAt ?? DateTime.now()).toIso8601String(),
  };

  factory DomainAutomation.fromJson(Map<String, dynamic> json) {
    final actionStr = json['action'] as String? ?? 'block';
    return DomainAutomation(
      id: json['id'] as String? ?? '',
      domain: json['domain'] as String? ?? '',
      action: actionStr == 'openTarget'
          ? AutomationAction.openTarget
          : AutomationAction.block,
      targetPackage: json['targetPackage'] as String?,
      targetLabel: json['targetLabel'] as String?,
      autoOpen: json['autoOpen'] as bool? ?? false,
      enabled: json['enabled'] as bool? ?? true,
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? ''),
    );
  }
}

class RulesetCacheInfo {
  const RulesetCacheInfo({
    required this.key,
    required this.providerCount,
    required this.updatedAt,
    required this.isCustomCached,
  });

  final String key;
  final int providerCount;
  final DateTime? updatedAt;
  final bool isCustomCached;
}
