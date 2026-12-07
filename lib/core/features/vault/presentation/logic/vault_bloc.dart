import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../utils/state_status.dart';
import '../../../inspector/data/model/inspection_models.dart';
import '../../../inspector/data/repository/inspector_repository.dart';
import '../../data/model/vault_models.dart';
import '../../data/repository/vault_repository.dart';

part 'vault_event.dart';
part 'vault_state.dart';
part 'vault_bloc.freezed.dart';

@injectable
class VaultBloc extends Bloc<VaultEvent, VaultState> {
  VaultBloc(this._vaultRepository, this._inspectorRepository)
    : super(const VaultState()) {
    on<LoadVaultEvent>(_onLoad);
    on<DeleteHistoryEvent>(_onDeleteHistory);
    on<ClearHistoryEvent>(_onClearHistory);
    on<SaveCustomRuleEvent>(_onSaveCustomRule);
    on<DeleteCustomRuleEvent>(_onDeleteCustomRule);
    on<SaveAutomationEvent>(_onSaveAutomation);
    on<DeleteAutomationEvent>(_onDeleteAutomation);
    on<UpdateRulesetsEvent>(_onUpdateRulesets);
    on<ResetRulesetsEvent>(_onResetRulesets);
    on<ExportBackupEvent>(_onExportBackup);
    on<ImportBackupEvent>(_onImportBackup);
    on<ClearVaultMessageEvent>(
      (event, emit) => emit(state.copyWith(statusMessage: null)),
    );
  }

  final VaultRepository _vaultRepository;
  final InspectorRepository _inspectorRepository;

  Future<void> _onLoad(LoadVaultEvent event, Emitter<VaultState> emit) async {
    emit(state.copyWith(status: StateStatus.loading));
    final history = await _vaultRepository.getHistory();
    final rules = await _vaultRepository.getCustomRules();
    final automations = await _vaultRepository.getAutomations();
    final browsers = await _vaultRepository.getInstalledBrowsers();
    final cacheInfo = await _vaultRepository.getClearUrlsCacheInfo();
    emit(
      state.copyWith(
        status: StateStatus.loaded,
        history: history,
        customRules: rules,
        automations: automations,
        installedBrowsers: browsers,
        rulesetCacheInfo: cacheInfo,
      ),
    );
  }

  Future<void> _onDeleteHistory(
    DeleteHistoryEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.deleteHistoryById(event.id);
    final history = await _vaultRepository.getHistory();
    emit(state.copyWith(history: history));
  }

  Future<void> _onClearHistory(
    ClearHistoryEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.clearHistory();
    emit(state.copyWith(history: const []));
  }

  Future<void> _onSaveCustomRule(
    SaveCustomRuleEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.saveCustomRule(event.rule);
    final rules = await _vaultRepository.getCustomRules();
    emit(state.copyWith(customRules: rules));
  }

  Future<void> _onDeleteCustomRule(
    DeleteCustomRuleEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.deleteCustomRule(event.id);
    final rules = await _vaultRepository.getCustomRules();
    emit(state.copyWith(customRules: rules));
  }

  Future<void> _onSaveAutomation(
    SaveAutomationEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.saveAutomation(event.automation);
    final automations = await _vaultRepository.getAutomations();
    emit(state.copyWith(automations: automations));
  }

  Future<void> _onDeleteAutomation(
    DeleteAutomationEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.deleteAutomation(event.id);
    final automations = await _vaultRepository.getAutomations();
    emit(state.copyWith(automations: automations));
  }

  Future<void> _onUpdateRulesets(
    UpdateRulesetsEvent event,
    Emitter<VaultState> emit,
  ) async {
    if (state.isUpdatingRulesets) return;
    emit(state.copyWith(isUpdatingRulesets: true, statusMessage: null));
    final res = await _vaultRepository.updateClearUrlsFromUpstream();
    if (res.success) {
      _inspectorRepository.invalidateCleanerCache();
    }
    final cacheInfo = await _vaultRepository.getClearUrlsCacheInfo();
    emit(
      state.copyWith(
        isUpdatingRulesets: false,
        rulesetCacheInfo: cacheInfo,
        statusMessage: res.message,
      ),
    );
  }

  Future<void> _onResetRulesets(
    ResetRulesetsEvent event,
    Emitter<VaultState> emit,
  ) async {
    await _vaultRepository.resetClearUrlsToBundled();
    _inspectorRepository.invalidateCleanerCache();
    final cacheInfo = await _vaultRepository.getClearUrlsCacheInfo();
    emit(
      state.copyWith(
        rulesetCacheInfo: cacheInfo,
        statusMessage: 'Reset to bundled ClearURLs ruleset.',
      ),
    );
  }

  Future<void> _onExportBackup(
    ExportBackupEvent event,
    Emitter<VaultState> emit,
  ) async {
    emit(state.copyWith(isBackingUp: true, statusMessage: null));
    final ok = await _vaultRepository.exportBackupToFile();
    emit(
      state.copyWith(
        isBackingUp: false,
        statusMessage: ok
            ? 'Backup saved to selected .json file.'
            : 'Backup export cancelled.',
      ),
    );
  }

  Future<void> _onImportBackup(
    ImportBackupEvent event,
    Emitter<VaultState> emit,
  ) async {
    emit(state.copyWith(isBackingUp: true, statusMessage: null));
    try {
      final ok = await _vaultRepository.importBackupFromFile();
      if (ok) {
        add(const LoadVaultEvent());
      }
      emit(
        state.copyWith(
          isBackingUp: false,
          statusMessage: ok
              ? 'Backup restored successfully.'
              : 'Backup import cancelled.',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isBackingUp: false,
          statusMessage: 'Invalid backup JSON file: $e',
        ),
      );
    }
  }
}
