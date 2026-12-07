part of 'vault_bloc.dart';

@freezed
abstract class VaultState with _$VaultState {
  const factory VaultState({
    @Default(StateStatus.initial) StateStatus status,
    @Default([]) List<InspectionHistoryEntry> history,
    @Default([]) List<CustomRule> customRules,
    @Default([]) List<DomainAutomation> automations,
    @Default([]) List<HandoffTarget> installedBrowsers,
    RulesetCacheInfo? rulesetCacheInfo,
    @Default(false) bool isUpdatingRulesets,
    @Default(false) bool isBackingUp,
    String? statusMessage,
  }) = _VaultState;
}
