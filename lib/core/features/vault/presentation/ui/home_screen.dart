import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_theme.dart';
import '../../../../utils/app_button.dart';
import '../../../../utils/app_neumorphism.dart';
import '../../../../utils/dimens.dart';
import '../../../../utils/neu_switch.dart';
import '../../../inspector/presentation/ui/intercept_screen.dart';
import '../../../inspector/presentation/ui/qr_scanner_screen.dart';
import '../../../inspector/presentation/ui/widgets/risk_badge.dart';
import '../../data/model/vault_models.dart';
import '../logic/home_bloc.dart';
import '../logic/vault_bloc.dart';
import 'management_sheets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final TextEditingController _pasteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<HomeBloc>().add(const RefreshDefaultBrowserEvent());
    }
  }

  void _inspectManualUrl([String? overrideUrl]) {
    final url = (overrideUrl ?? _pasteController.text).trim();
    if (url.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => SizedBox(
        height: MediaQuery.of(ctx).size.height,
        child: InterceptScreen(
          initialUrlOverride: url,
          onDismissOverride: () => Navigator.of(ctx).pop(),
        ),
      ),
    ).then((_) {
      if (mounted) {
        context.read<VaultBloc>().add(const LoadVaultEvent());
      }
    });
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (text.isNotEmpty) {
      _pasteController.text = text;
    }
  }

  Future<void> _openQrScanner() async {
    final scannedUrl = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(builder: (_) => const QrScannerScreen()),
    );
    if (scannedUrl != null && scannedUrl.isNotEmpty && mounted) {
      _pasteController.text = scannedUrl;
      _inspectManualUrl(scannedUrl);
    }
  }

  void _showVirusTotalDialog(bool hasKey) {
    final controller = TextEditingController();
    final homeBloc = context.read<HomeBloc>();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Opt-In VirusTotal Scanner'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VirusTotal checks a URL against 70+ security engines (Google Safe Browsing, Kaspersky, Bitdefender, etc.).',
                style: context.appTypography.bodySmall,
              ),
              const SizedBox(height: 10),
              Text(
                'How to get your free personal API key:',
                style: context.appTypography.titleSmall,
              ),
              const SizedBox(height: 4),
              Text(
                '1. Sign up or log in at virustotal.com (free).\n'
                '2. Tap your Profile Icon -> API Key.\n'
                '3. Copy and paste your key below (stored encrypted on-device).',
                style: context.appTypography.bodySmall,
              ),
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: () {
                  homeBloc.add(
                    const OpenExternalUrlEvent(
                      'https://www.virustotal.com/gui/my-apikey',
                    ),
                  );
                },
                icon: const Icon(Icons.open_in_new_rounded, size: 16),
                label: const Text('Get Free API Key'),
              ),
              const SizedBox(height: 8),
              NeuSurface(
                style: NeuStyle.pressed,
                radius: 14,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: TextField(
                  controller: controller,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    hintText: hasKey
                        ? 'Enter new key to replace saved key'
                        : 'Paste VirusTotal v3 API key',
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          if (hasKey)
            TextButton(
              onPressed: () {
                homeBloc.add(const SaveVirusTotalKeyEvent(null));
                Navigator.of(ctx).pop();
              },
              child: const Text('Remove Key'),
            ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              homeBloc.add(SaveVirusTotalKeyEvent(controller.text));
              Navigator.of(ctx).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showAttributions() {
    final typography = context.appTypography;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('About & Attributions'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'LinkSentinel — Know before you open.',
                style: typography.titleSmall,
              ),
              const SizedBox(height: 6),
              Text(
                'Licensed under the MIT License.',
                style: typography.bodyMedium,
              ),
              const SizedBox(height: 12),
              Text(
                'Functional Reference & Inspiration',
                style: typography.titleSmall,
              ),
              Text(
                'Inspired by TrianguloY/URLCheck (CC BY 4.0)\n'
                'https://github.com/TrianguloY/URLCheck',
                style: typography.bodySmall,
              ),
              const SizedBox(height: 12),
              Text('Bundled Offline Rulesets', style: typography.titleSmall),
              Text(
                'ClearURLs ruleset schema (LGPL-3.0) for tracking parameter removal, '
                'plus local shortener/tracker pattern lists.',
                style: typography.bodySmall,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pasteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final homeBloc = context.read<HomeBloc>();

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, homeState) {
        return BlocBuilder<VaultBloc, VaultState>(
          builder: (context, vaultState) {
            return Scaffold(
              backgroundColor: colors.background,
              appBar: AppBar(
                title: const Text('LinkSentinel'),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: NeuSurface(
                      style: NeuStyle.raised,
                      radius: 12,
                      distance: 3,
                      blur: 8,
                      padding: const EdgeInsets.all(8),
                      onTap: _openQrScanner,
                      child: Icon(
                        Icons.qr_code_scanner_rounded,
                        size: 20,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Tooltip(
                      message: 'About & Attributions',
                      child: NeuSurface(
                        style: NeuStyle.raised,
                        radius: 12,
                        distance: 3,
                        blur: 8,
                        padding: const EdgeInsets.all(8),
                        onTap: _showAttributions,
                        child: Icon(
                          Icons.info_outline_rounded,
                          size: 20,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              body: ListView(
                padding: const EdgeInsets.fromLTRB(
                  Dimens.largePadding,
                  Dimens.padding,
                  Dimens.largePadding,
                  Dimens.extraLargePadding,
                ),
                children: [
                  _buildDefaultBrowserHero(
                    context,
                    homeState.isDefaultBrowser,
                    homeBloc,
                  ),
                  const SizedBox(height: Dimens.veryLargePadding),
                  _buildQuickInspectCard(context),
                  const SizedBox(height: Dimens.veryLargePadding),
                  _buildSectionLabel(context, 'RECENT INSPECTIONS'),
                  const SizedBox(height: Dimens.padding),
                  _buildRecentInspectionsPreview(context, vaultState.history),
                  const SizedBox(height: Dimens.veryLargePadding),
                  _buildSectionLabel(context, 'PRIVACY & APPEARANCE'),
                  const SizedBox(height: Dimens.padding),
                  _buildPrivacyAndThemeCard(
                    context,
                    homeState.preferences,
                    homeBloc,
                  ),
                  const SizedBox(height: Dimens.veryLargePadding),
                  _buildSectionLabel(context, 'RULES, AUTOMATIONS & SCANNERS'),
                  const SizedBox(height: Dimens.padding),
                  _buildManagementSection(
                    context,
                    homeState.preferences,
                    vaultState,
                  ),
                  const SizedBox(height: Dimens.veryLargePadding),
                  _buildSectionLabel(context, 'BACKUP & ABOUT'),
                  const SizedBox(height: Dimens.padding),
                  _buildBackupAndAboutSection(context, homeBloc),
                  const SizedBox(height: Dimens.largePadding),
                  Center(
                    child: Text(
                      '100% Pure Local • Drift SQLite • Encrypted Keystore',
                      style: typography.caption,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionLabel(BuildContext context, String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        label,
        style: context.appTypography.labelSmall.copyWith(
          color: context.appColors.textTertiary,
        ),
      ),
    );
  }

  Widget _buildDefaultBrowserHero(
    BuildContext context,
    bool isDefaultBrowser,
    HomeBloc homeBloc,
  ) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return NeuSurface(
      style: NeuStyle.raised,
      radius: 22,
      padding: const EdgeInsets.all(Dimens.largePadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NeuSurface(
            style: NeuStyle.pressed,
            radius: 16,
            distance: 4,
            blur: 8,
            padding: const EdgeInsets.all(12),
            child: Icon(
              isDefaultBrowser
                  ? Icons.verified_user_rounded
                  : Icons.shield_outlined,
              size: 28,
              color: isDefaultBrowser ? colors.success : colors.primary,
            ),
          ),
          const SizedBox(width: Dimens.mediumPadding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isDefaultBrowser
                      ? 'Default Browser Active'
                      : 'Not Set as Default Browser',
                  style: typography.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isDefaultBrowser
                      ? 'Links tapped in WhatsApp, email, and other apps open in LinkSentinel first.'
                      : 'Set LinkSentinel as your default browser to inspect links before opening them.',
                  style: typography.bodySmall,
                ),
                if (!isDefaultBrowser) ...[
                  const SizedBox(height: Dimens.mediumPadding),
                  AppButton(
                    text: 'Set as Default Browser',
                    color: colors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 11,
                    ),
                    borderRadius: 14,
                    textStyle: typography.button,
                    onPressed: () =>
                        homeBloc.add(const RequestDefaultBrowserEvent()),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInspectCard(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return NeuSurface(
      style: NeuStyle.raised,
      radius: 22,
      padding: const EdgeInsets.all(Dimens.largePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Inspect a URL', style: typography.titleMedium),
          const SizedBox(height: Dimens.mediumPadding),
          NeuSurface(
            style: NeuStyle.pressed,
            radius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.link_rounded, size: 18, color: colors.textTertiary),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _pasteController,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.search,
                    style: typography.bodyMedium.copyWith(
                      color: colors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: 'https://example.com/?utm_source=...',
                      hintStyle: typography.bodySmall,
                    ),
                    onSubmitted: (_) => _inspectManualUrl(),
                  ),
                ),
                const SizedBox(width: 8),
                Tooltip(
                  message: 'Paste from clipboard',
                  child: NeuSurface(
                    style: NeuStyle.raised,
                    radius: 10,
                    distance: 3,
                    blur: 6,
                    padding: const EdgeInsets.all(6),
                    onTap: _pasteFromClipboard,
                    child: Icon(
                      Icons.content_paste_rounded,
                      size: 16,
                      color: colors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: Dimens.mediumPadding),
          Row(
            children: [
              NeuSurface(
                style: NeuStyle.raised,
                radius: 14,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                onTap: _openQrScanner,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.qr_code_scanner_rounded,
                      size: 18,
                      color: colors.textPrimary,
                    ),
                    const SizedBox(width: 6),
                    Text('Scan QR', style: typography.labelLarge),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  text: 'Inspect',
                  color: colors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  borderRadius: 14,
                  icon: Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: colors.primary.computeLuminance() > 0.5
                        ? const Color(0xFF282B4A)
                        : colors.vanilla,
                  ),
                  onPressed: _inspectManualUrl,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentInspectionsPreview(
    BuildContext context,
    List<InspectionHistoryEntry> history,
  ) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final recent = history.take(3).toList();

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 20,
      padding: const EdgeInsets.all(Dimens.largePadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history_rounded, size: 20, color: colors.textTertiary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  recent.isEmpty
                      ? 'No recent inspections yet.'
                      : 'Latest ${recent.length} of ${history.length} inspection(s)',
                  style: typography.bodySmall,
                ),
              ),
              NeuSurface(
                style: NeuStyle.raised,
                radius: 10,
                distance: 3,
                blur: 6,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                onTap: () => showHistorySheet(
                  context: context,
                  onInspectUrl: _inspectManualUrl,
                ),
                child: Text(
                  'History',
                  style: typography.labelMedium.copyWith(color: colors.primary),
                ),
              ),
            ],
          ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...recent.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: NeuSurface(
                  style: NeuStyle.raised,
                  radius: 12,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  onTap: () => _inspectManualUrl(entry.activeUrl),
                  child: Row(
                    children: [
                      RiskBadge(level: entry.riskLevel),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          entry.activeUrl,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: typography.bodySmall.copyWith(
                            fontFamily: 'monospace',
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPrivacyAndThemeCard(
    BuildContext context,
    AppPreferencesData prefs,
    HomeBloc homeBloc,
  ) {
    final typography = context.appTypography;

    return NeuSurface(
      style: NeuStyle.raised,
      radius: 22,
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.largePadding,
        vertical: Dimens.padding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSwitchRow(
            context,
            icon: Icons.cleaning_services_outlined,
            title: 'Strip tracking parameters',
            subtitle: 'Remove ClearURLs trackers locally with visible diff.',
            value: prefs.applyClearUrls,
            onChanged: (v) => homeBloc.add(ToggleClearUrlsEvent(v)),
          ),
          const Divider(height: 20),
          _buildSwitchRow(
            context,
            icon: Icons.link_off_rounded,
            title: 'Unwrap redirect wrappers',
            subtitle: 'Extract Google, Facebook, and SafeLinks targets locally.',
            value: prefs.unwrapWrappers,
            onChanged: (v) => homeBloc.add(ToggleUnwrapWrappersEvent(v)),
          ),
          const Divider(height: 20),
          _buildSwitchRow(
            context,
            icon: Icons.unfold_more_rounded,
            title: 'Auto-unshorten known shorteners',
            subtitle: 'Automatically resolve bit.ly / t.co on-device.',
            value: prefs.autoUnshortenShorteners,
            onChanged: (v) => homeBloc.add(ToggleAutoUnshortenEvent(v)),
          ),
          const Divider(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Appearance Theme', style: typography.titleSmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: AppThemeMode.values.map((mode) {
                    final label = switch (mode) {
                      AppThemeMode.system => 'System',
                      AppThemeMode.light => 'Light',
                      AppThemeMode.dark => 'Dark',
                    };
                    return ChoiceChip(
                      label: Text(label),
                      selected: prefs.themeMode == mode,
                      onSelected: (_) =>
                          homeBloc.add(ChangeThemeModeEvent(mode)),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          NeuSurface(
            style: NeuStyle.pressed,
            radius: 12,
            distance: 3,
            blur: 6,
            padding: const EdgeInsets.all(8),
            child: Icon(icon, size: 18, color: colors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: typography.titleSmall),
                const SizedBox(height: 2),
                Text(subtitle, style: typography.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 12),
          NeuSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildManagementSection(
    BuildContext context,
    AppPreferencesData prefs,
    VaultState vaultState,
  ) {
    final cacheInfo = vaultState.rulesetCacheInfo;
    return NeuSurface(
      style: NeuStyle.raised,
      radius: 22,
      padding: const EdgeInsets.all(Dimens.mediumPadding),
      child: Column(
        children: [
          _buildActionRow(
            context,
            icon: Icons.rule_rounded,
            title: 'Custom Regex & Host Blocklists',
            subtitle:
                '${vaultState.customRules.length} custom rule(s) configured.',
            onTap: () => showCustomRulesSheet(context: context),
          ),
          const Divider(height: 16),
          _buildActionRow(
            context,
            icon: Icons.alt_route_rounded,
            title: 'Per-Domain Automations',
            subtitle:
                '${vaultState.automations.length} domain rule(s) configured.',
            onTap: () => showAutomationsSheet(context: context),
          ),
          const Divider(height: 16),
          _buildActionRow(
            context,
            icon: Icons.security_rounded,
            title: 'Opt-In VirusTotal Scanner',
            subtitle: prefs.hasVirusTotalKey
                ? 'API key saved in encrypted keystore'
                : 'Tap for 3-step setup & free API key link',
            onTap: () => _showVirusTotalDialog(prefs.hasVirusTotalKey),
          ),
          const Divider(height: 16),
          _buildActionRow(
            context,
            icon: Icons.sync_rounded,
            title: 'Update Offline Rulesets',
            subtitle: cacheInfo != null && cacheInfo.isCustomCached
                ? '${cacheInfo.providerCount} providers cached'
                : 'Using bundled ClearURLs defaults',
            onTap: () => showRulesetUpdaterSheet(context: context),
          ),
        ],
      ),
    );
  }

  Widget _buildBackupAndAboutSection(
    BuildContext context,
    HomeBloc homeBloc,
  ) {
    return NeuSurface(
      style: NeuStyle.raised,
      radius: 22,
      padding: const EdgeInsets.all(Dimens.mediumPadding),
      child: Column(
        children: [
          _buildActionRow(
            context,
            icon: Icons.import_export_rounded,
            title: 'Export / Import Backup (.json)',
            subtitle: 'Save or restore rules & settings via Android Files.',
            onTap: () => showBackupRestoreSheet(
              context: context,
              onRestored: () => homeBloc.add(const LoadHomeEvent()),
            ),
          ),
          const Divider(height: 16),
          _buildActionRow(
            context,
            icon: Icons.info_outline_rounded,
            title: 'About & Attributions',
            subtitle: 'MIT License, TrianguloY/URLCheck, ClearURLs.',
            onTap: _showAttributions,
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Row(
            children: [
              NeuSurface(
                style: NeuStyle.pressed,
                radius: 12,
                distance: 3,
                blur: 6,
                padding: const EdgeInsets.all(8),
                child: Icon(icon, size: 18, color: colors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: typography.titleSmall),
                    const SizedBox(height: 2),
                    Text(subtitle, style: typography.bodySmall),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: colors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
