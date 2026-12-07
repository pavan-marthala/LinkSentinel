part of 'vault_bloc.dart';

@freezed
sealed class VaultEvent with _$VaultEvent {
  const factory VaultEvent.load() = LoadVaultEvent;
  const factory VaultEvent.deleteHistory(String id) = DeleteHistoryEvent;
  const factory VaultEvent.clearHistory() = ClearHistoryEvent;
  const factory VaultEvent.saveCustomRule(CustomRule rule) =
      SaveCustomRuleEvent;
  const factory VaultEvent.deleteCustomRule(String id) = DeleteCustomRuleEvent;
  const factory VaultEvent.saveAutomation(DomainAutomation automation) =
      SaveAutomationEvent;
  const factory VaultEvent.deleteAutomation(String id) = DeleteAutomationEvent;
  const factory VaultEvent.updateRulesets() = UpdateRulesetsEvent;
  const factory VaultEvent.resetRulesets() = ResetRulesetsEvent;
  const factory VaultEvent.exportBackup() = ExportBackupEvent;
  const factory VaultEvent.importBackup() = ImportBackupEvent;
  const factory VaultEvent.clearMessage() = ClearVaultMessageEvent;
}
