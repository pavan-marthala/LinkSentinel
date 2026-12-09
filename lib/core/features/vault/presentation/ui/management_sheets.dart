import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_theme.dart';
import '../../../../utils/app_button.dart';
import '../../../../utils/neu_card.dart';
import '../../../../utils/dimens.dart';
import '../../../../utils/neu_switch.dart';
import '../../../inspector/data/model/inspection_models.dart';
import '../../../inspector/presentation/ui/widgets/risk_badge.dart';
import '../../data/model/vault_models.dart';
import '../logic/vault_bloc.dart';

void _showFeatureInfoDialog(
  BuildContext context, {
  required String title,
  required String whatItIs,
  required String howToUse,
  required String whyItHelps,
}) {
  final typography = context.appTypography;
  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('What is this?', style: typography.titleSmall),
            const SizedBox(height: 4),
            Text(whatItIs, style: typography.bodySmall),
            const SizedBox(height: 12),
            Text('How to use it', style: typography.titleSmall),
            const SizedBox(height: 4),
            Text(howToUse, style: typography.bodySmall),
            const SizedBox(height: 12),
            Text('Why it helps', style: typography.titleSmall),
            const SizedBox(height: 4),
            Text(whyItHelps, style: typography.bodySmall),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Got it'),
        ),
      ],
    ),
  );
}

Future<void> showHistorySheet({
  required BuildContext context,
  required ValueChanged<String> onInspectUrl,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _HistorySheet(onInspectUrl: onInspectUrl),
  );
}

Future<void> showCustomRulesSheet({required BuildContext context}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _CustomRulesSheet(),
  );
}

Future<void> showAutomationsSheet({required BuildContext context}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _AutomationsSheet(),
  );
}

class _HistorySheet extends StatefulWidget {
  const _HistorySheet({required this.onInspectUrl});
  final ValueChanged<String> onInspectUrl;

  @override
  State<_HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<_HistorySheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return BlocBuilder<VaultBloc, VaultState>(
      builder: (context, state) {
        final filtered = _query.isEmpty
            ? state.history
            : state.history
                  .where(
                    (e) =>
                        e.activeUrl.toLowerCase().contains(_query) ||
                        e.originalUrl.toLowerCase().contains(_query),
                  )
                  .toList();

        return Container(
          height: MediaQuery.of(context).size.height * 0.78,
          decoration: BoxDecoration(
            color: colors.surfaceLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(Dimens.largePadding),
          child: Column(
            children: [
              Row(
                children: [
                  Text('Inspection History', style: typography.titleLarge),
                  const Spacer(),
                  if (state.history.isNotEmpty)
                    TextButton(
                      onPressed: () => context.read<VaultBloc>().add(
                        const ClearHistoryEvent(),
                      ),
                      child: const Text('Clear All'),
                    ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              NeuCard(
                style: NeuStyle.pressed,
                radius: 14,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintText: 'Search URL history...',
                  ),
                  onChanged: (v) =>
                      setState(() => _query = v.trim().toLowerCase()),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Text(
                          'No matching history entries.',
                          style: typography.bodySmall,
                        ),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, idx) {
                          final entry = filtered[idx];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: NeuCard(
                              style: NeuStyle.raised,
                              radius: 14,
                              padding: const EdgeInsets.all(12),
                              onTap: () {
                                Navigator.of(context).pop();
                                widget.onInspectUrl(entry.activeUrl);
                              },
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        RiskBadge(level: entry.riskLevel),
                                        const SizedBox(height: 6),
                                        Text(
                                          entry.activeUrl,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: typography.bodySmall.copyWith(
                                            fontFamily: 'monospace',
                                            color: colors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colors.error,
                                    ),
                                    onPressed: () => context
                                        .read<VaultBloc>()
                                        .add(DeleteHistoryEvent(entry.id)),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CustomRulesSheet extends StatefulWidget {
  const _CustomRulesSheet();

  @override
  State<_CustomRulesSheet> createState() => _CustomRulesSheetState();
}

class _CustomRulesSheetState extends State<_CustomRulesSheet> {
  final _nameCtrl = TextEditingController();
  final _patternCtrl = TextEditingController();
  bool _isRegex = false;

  void _addRule(int currentCount) {
    final pattern = _patternCtrl.text.trim();
    if (pattern.isEmpty) return;
    final name = _nameCtrl.text.trim().isEmpty
        ? 'Rule ${currentCount + 1}'
        : _nameCtrl.text.trim();
    context.read<VaultBloc>().add(
      SaveCustomRuleEvent(
        CustomRule(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name,
          pattern: pattern,
          isRegex: _isRegex,
          createdAt: DateTime.now(),
        ),
      ),
    );
    _nameCtrl.clear();
    _patternCtrl.clear();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _patternCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return BlocBuilder<VaultBloc, VaultState>(
      builder: (context, state) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.82,
          decoration: BoxDecoration(
            color: colors.surfaceLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(Dimens.largePadding),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Blocklist',
                    style: typography.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'How Custom Rules work',
                    onPressed: () => _showFeatureInfoDialog(
                      context,
                      title: 'Custom Rules & Blocklists',
                      whatItIs: 'Your personal watchlist of websites or URL patterns you want LinkSentinel to flag immediately—even if they are not on any public blocklist.',
                      howToUse:
                          '• Host rule (simple): Type a domain like "temu.com" or "spam-deals.xyz".\n'
                          '• Regex rule (advanced): Toggle "Use Regex" and enter a pattern like "password-reset|wallet-connect".',
                      whyItHelps: 'Any matching link raises the risk level to High and shows your custom rule in Evidence & Signals before you open it.',
                    ),
                    icon: Icon(
                      Icons.info_outline_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              NeuCard(
                style: NeuStyle.pressed,
                radius: 16,
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: _nameCtrl,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: 'Rule name (e.g. Spam Store)',
                      ),
                    ),
                    const Divider(height: 14),
                    TextField(
                      controller: _patternCtrl,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: 'Domain (evil.com) or regex pattern',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text('Use Regex', style: typography.labelMedium),
                        const SizedBox(width: 8),
                        NeuSwitch(
                          value: _isRegex,
                          onChanged: (v) => setState(() => _isRegex = v),
                        ),
                        const Spacer(),
                        AppButton(
                          text: 'Add Rule',
                          color: colors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          borderRadius: 12,
                          onPressed: () => _addRule(state.customRules.length),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: state.customRules.isEmpty
                    ? Center(
                        child: Text(
                          'No custom rules yet. Tap (i) above for examples.',
                          style: typography.bodySmall,
                        ),
                      )
                    : ListView.builder(
                        itemCount: state.customRules.length,
                        itemBuilder: (context, idx) {
                          final rule = state.customRules[idx];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: NeuCard(
                              style: NeuStyle.raised,
                              radius: 14,
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          rule.name,
                                          style: typography.titleSmall,
                                        ),
                                        Text(
                                          '${rule.isRegex ? "Regex" : "Host"}: ${rule.pattern}',
                                          style: typography.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  NeuSwitch(
                                    value: rule.enabled,
                                    onChanged: (v) =>
                                        context.read<VaultBloc>().add(
                                          SaveCustomRuleEvent(
                                            rule.copyWith(enabled: v),
                                          ),
                                        ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colors.error,
                                    ),
                                    onPressed: () => context
                                        .read<VaultBloc>()
                                        .add(DeleteCustomRuleEvent(rule.id)),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AutomationsSheet extends StatefulWidget {
  const _AutomationsSheet();

  @override
  State<_AutomationsSheet> createState() => _AutomationsSheetState();
}

class _AutomationsSheetState extends State<_AutomationsSheet> {
  final _domainCtrl = TextEditingController();
  HandoffTarget? _selectedTarget;
  bool _autoOpen = false;
  String? _validationError;

  String _normalizeDomain(String raw) {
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

  void _add(List<HandoffTarget> browsers, List<DomainAutomation> existing) {
    final domain = _normalizeDomain(_domainCtrl.text);
    if (domain.isEmpty) {
      setState(() => _validationError = 'Enter a domain such as google.com.');
      return;
    }
    if (domain.contains(' ') || !domain.contains('.')) {
      setState(
        () => _validationError = 'Enter a valid domain (e.g. google.com).',
      );
      return;
    }
    final duplicate = existing.any(
      (a) => _normalizeDomain(a.domain) == domain,
    );
    if (duplicate) {
      setState(
        () => _validationError =
            'An automation for $domain already exists. Delete it below to replace.',
      );
      return;
    }

    final target =
        _selectedTarget ?? (browsers.isNotEmpty ? browsers.first : null);
    if (target == null) {
      setState(() => _validationError = 'No installed browsers found.');
      return;
    }

    setState(() => _validationError = null);
    context.read<VaultBloc>().add(
      SaveAutomationEvent(
        DomainAutomation(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          domain: domain,
          action: AutomationAction.openTarget,
          targetPackage: target.packageName,
          targetLabel: target.label,
          autoOpen: _autoOpen,
          createdAt: DateTime.now(),
        ),
      ),
    );
    _domainCtrl.clear();
  }

  @override
  void dispose() {
    _domainCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return BlocBuilder<VaultBloc, VaultState>(
      builder: (context, state) {
        final browsers = state.installedBrowsers;
        final currentTarget =
            _selectedTarget ?? (browsers.isNotEmpty ? browsers.first : null);

        return Container(
          height: MediaQuery.of(context).size.height * 0.84,
          decoration: BoxDecoration(
            color: colors.surfaceLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(Dimens.largePadding),
          child: Column(
            children: [
              Row(
                children: [
                  Text('Per-Domain Automations', style: typography.titleLarge),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: 'How Automations work',
                    onPressed: () => _showFeatureInfoDialog(
                      context,
                      title: 'Per-Domain Automations',
                      whatItIs:
                          'Browser preferences for specific websites. Whenever a matching link arrives, LinkSentinel sets your chosen browser as the default open button.',
                      howToUse:
                          'Enter a domain (e.g. google.com), pick your preferred browser, and optionally turn on "Auto-open after cleaning".\n\nTo block or warn about a domain instead, use Custom Rules (Blocklist).',
                      whyItHelps:
                          'Saves taps for trusted sites while still stripping tracking parameters—and automatically pauses if a High/Critical risk is detected.',
                    ),
                    icon: Icon(
                      Icons.info_outline_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              NeuCard(
                style: NeuStyle.pressed,
                radius: 16,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _domainCtrl,
                      onChanged: (_) {
                        if (_validationError != null) {
                          setState(() => _validationError = null);
                        }
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: 'Domain (e.g. google.com or github.com)',
                      ),
                    ),
                    if (_validationError != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        _validationError!,
                        style: typography.bodySmall.copyWith(
                          color: colors.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    if (browsers.isNotEmpty)
                      DropdownButtonFormField<HandoffTarget>(
                          initialValue: currentTarget,
                          decoration: const InputDecoration(
                            labelText: 'Target Browser',
                            isDense: true,
                          ),
                          items: browsers
                              .map(
                                (b) => DropdownMenuItem<HandoffTarget>(
                                  value: b,
                                  child: Row(
                                    children: [
                                      if (b.iconBytes != null) ...[
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                          child: Image.memory(
                                            b.iconBytes!,
                                            width: 20,
                                            height: 20,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                      ],
                                      Text(b.label),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedTarget = val),
                        ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Auto-open after cleaning (pauses on High/Critical risk)',
                              style: typography.bodySmall,
                            ),
                          ),
                          const SizedBox(width: 8),
                          NeuSwitch(
                            value: _autoOpen,
                            onChanged: (v) => setState(() => _autoOpen = v),
                          ),
                        ],
                      ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: AppButton(
                        text: 'Save Automation',
                        color: colors.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        borderRadius: 12,
                        onPressed: () => _add(browsers, state.automations),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: state.automations.isEmpty
                    ? Center(
                        child: Text(
                          'No domain automations yet. Tap (i) above to learn how they work.',
                          style: typography.bodySmall,
                        ),
                      )
                    : ListView.builder(
                        itemCount: state.automations.length,
                        itemBuilder: (context, idx) {
                          final item = state.automations[idx];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: NeuCard(
                              style: NeuStyle.raised,
                              radius: 14,
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.domain,
                                          style: typography.titleSmall,
                                        ),
                                        Text(
                                          item.action == AutomationAction.block
                                              ? 'Block & flag as Critical'
                                              : '${item.autoOpen ? "Auto-open" : "Prefer"} ${item.targetLabel ?? item.targetPackage ?? "browser"}',
                                          style: typography.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  NeuSwitch(
                                    value: item.enabled,
                                    onChanged: (v) =>
                                        context.read<VaultBloc>().add(
                                          SaveAutomationEvent(
                                            item.copyWith(enabled: v),
                                          ),
                                        ),
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: colors.error,
                                    ),
                                    onPressed: () => context
                                        .read<VaultBloc>()
                                        .add(DeleteAutomationEvent(item.id)),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
