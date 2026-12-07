import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../theme/app_theme.dart';
import '../../../../../utils/app_button.dart';
import '../../../../../utils/app_neumorphism.dart';
import '../../../../../utils/app_split_button.dart';
import '../../../../../utils/dimens.dart';
import '../../../../vault/data/model/vault_models.dart';
import '../../../data/model/inspection_models.dart';
import 'risk_badge.dart';

class UrlInspectionSheetContent extends StatelessWidget {
  const UrlInspectionSheetContent({
    super.key,
    required this.scrollController,
    required this.activeUrl,
    required this.originalUrl,
    required this.parsed,
    required this.diff,
    required this.risk,
    required this.useCleaned,
    required this.editController,
    required this.urlFocusNode,
    required this.isInspectingNetwork,
    required this.networkResult,
    this.isScanningVirusTotal = false,
    this.virusTotalResult,
    this.hasVirusTotalKey = false,
    this.matchedAutomation,
    required this.targets,
    required this.onToggleUseCleaned,
    required this.onApplyEditedUrl,
    required this.onRemoveQueryParam,
    required this.onInspectDestination,
    this.onScanVirusTotal,
    this.onQuickBlockDomain,
    this.onQuickAlwaysOpenIn,
    required this.onOpenTarget,
    required this.onShareUrl,
    required this.onDismiss,
  });

  final ScrollController scrollController;
  final String activeUrl;
  final String originalUrl;
  final ParsedUrl parsed;
  final UrlDiffResult diff;
  final RiskAssessment risk;
  final bool useCleaned;
  final TextEditingController editController;
  final FocusNode urlFocusNode;
  final bool isInspectingNetwork;
  final NetworkInspectionResult? networkResult;
  final bool isScanningVirusTotal;
  final VirusTotalResult? virusTotalResult;
  final bool hasVirusTotalKey;
  final DomainAutomation? matchedAutomation;
  final List<HandoffTarget> targets;
  final ValueChanged<bool> onToggleUseCleaned;
  final ValueChanged<String> onApplyEditedUrl;
  final ValueChanged<int> onRemoveQueryParam;
  final VoidCallback onInspectDestination;
  final VoidCallback? onScanVirusTotal;
  final VoidCallback? onQuickBlockDomain;
  final ValueChanged<HandoffTarget>? onQuickAlwaysOpenIn;
  final ValueChanged<HandoffTarget> onOpenTarget;
  final VoidCallback onShareUrl;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final browsers = targets.where((t) => t.isBrowser).toList();
    final nativeApps = targets.where((t) => !t.isBrowser).toList();
    final primaryBrowser = _pickDefaultBrowser(browsers);

    return Column(
      children: [
        Expanded(
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(
              Dimens.largePadding,
              Dimens.padding,
              Dimens.largePadding,
              Dimens.mediumPadding,
            ),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: Dimens.mediumPadding),
                  decoration: BoxDecoration(
                    color: colors.borderLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Row(
                children: [
                  RiskBadge(level: risk.level),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: onDismiss,
                    icon: Icon(Icons.close, color: colors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: Dimens.smallPadding),
              Text(
                risk.summary,
                style: typography.bodyMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: Dimens.mediumPadding),
              _buildUrlCard(context),
              const SizedBox(height: Dimens.mediumPadding),
              AppButton(
                text: isInspectingNetwork
                    ? 'Inspecting...'
                    : 'Inspect Destination',
                color: colors.primary,
                width: double.infinity,
                borderRadius: 16,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                isLoading: isInspectingNetwork,
                icon: Icon(Icons.radar, size: 18, color: colors.vanilla),
                onPressed: (!parsed.isValid || isInspectingNetwork)
                    ? null
                    : onInspectDestination,
              ),
              if (hasVirusTotalKey && onScanVirusTotal != null) ...[
                const SizedBox(height: 10),
                AppButton(
                  text: isScanningVirusTotal
                      ? 'Scanning VirusTotal...'
                      : 'Scan with VirusTotal',
                  color: colors.surfaceDark,
                  width: double.infinity,
                  borderRadius: 16,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 11,
                  ),
                  isLoading: isScanningVirusTotal,
                  icon: Icon(
                    Icons.security_rounded,
                    size: 18,
                    color: colors.textPrimary,
                  ),
                  textStyle: typography.button.copyWith(
                    color: colors.textPrimary,
                  ),
                  onPressed: (!parsed.isValid || isScanningVirusTotal)
                      ? null
                      : onScanVirusTotal,
                ),
              ],
              if (virusTotalResult != null) ...[
                const SizedBox(height: 10),
                _buildVirusTotalTile(context, virusTotalResult!),
              ],
              if (matchedAutomation != null) ...[
                const SizedBox(height: 10),
                _buildAutomationNotice(context, matchedAutomation!),
              ],
              if (parsed.isValid &&
                  (onQuickBlockDomain != null ||
                      onQuickAlwaysOpenIn != null)) ...[
                const SizedBox(height: 10),
                _buildQuickDomainRuleRow(context, primaryBrowser),
              ],
              const SizedBox(height: Dimens.largePadding),
              if (risk.evidences.isNotEmpty) ...[
                _buildEvidenceSection(context),
                const SizedBox(height: Dimens.mediumPadding),
              ],
              if (parsed.isValid) ...[
                _buildNetworkSection(context),
                const SizedBox(height: Dimens.mediumPadding),
                _buildBreakdownSection(context),
                const SizedBox(height: Dimens.mediumPadding),
              ],
              if (nativeApps.isNotEmpty) ...[
                Text('Compatible Native Apps', style: typography.titleSmall),
                const SizedBox(height: 6),
                ...nativeApps.map(
                  (t) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: NeuSurface(
                      style: NeuStyle.raised,
                      radius: 14,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      onTap: parsed.isValid ? () => onOpenTarget(t) : null,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: _buildTargetIcon(context, t, Icons.open_in_new),
                        title: Text(t.label, style: typography.titleSmall),
                        subtitle: Text(
                          t.packageName,
                          style: typography.bodySmall,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        _buildBottomActionBar(context, browsers, nativeApps),
      ],
    );
  }

  Widget _buildQuickDomainRuleRow(
    BuildContext context,
    HandoffTarget? primaryBrowser,
  ) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return Row(
      children: [
        if (onQuickAlwaysOpenIn != null && primaryBrowser != null)
          Expanded(
            child: NeuSurface(
              style: NeuStyle.raised,
              radius: 12,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              onTap: () => onQuickAlwaysOpenIn!(primaryBrowser),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.alt_route_rounded,
                    size: 15,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Always ${primaryBrowser.label}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: typography.labelMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (onQuickAlwaysOpenIn != null &&
            primaryBrowser != null &&
            onQuickBlockDomain != null)
          const SizedBox(width: 10),
        if (onQuickBlockDomain != null)
          Expanded(
            child: NeuSurface(
              style: NeuStyle.raised,
              radius: 12,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              onTap: onQuickBlockDomain,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.block_rounded, size: 15, color: colors.error),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      'Block Site',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: typography.labelMedium.copyWith(
                        color: colors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUrlCard(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    return NeuSurface(
      padding: const EdgeInsets.all(Dimens.mediumPadding),
      style: NeuStyle.pressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                diff.wasModified && useCleaned ? 'Cleaned URL' : 'Active URL',
                style: typography.labelLarge.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              if (diff.isShortener)
                NeuSurface(
                  style: NeuStyle.raised,
                  radius: 12,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  onTap: isInspectingNetwork ? null : onInspectDestination,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isInspectingNetwork)
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.primary,
                          ),
                        )
                      else
                        Icon(
                          Icons.unfold_more_rounded,
                          size: 16,
                          color: colors.primary,
                        ),
                      const SizedBox(width: 4),
                      Text(
                        isInspectingNetwork ? 'Unshortening...' : 'Unshorten',
                        style: typography.labelMedium.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: editController,
            builder: (context, value, _) {
              final hasChanges = value.text.trim() != activeUrl;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: editController,
                    focusNode: urlFocusNode,
                    maxLines: null,
                    minLines: 1,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.done,
                    style: typography.bodyMedium.copyWith(
                      fontFamily: 'monospace',
                      color: colors.textPrimary,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      hintText: 'Enter URL',
                    ),
                    onSubmitted: onApplyEditedUrl,
                    onTapOutside: (_) => urlFocusNode.unfocus(),
                  ),
                  if (hasChanges) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: NeuSurface(
                        style: NeuStyle.raised,
                        color: colors.primary,
                        radius: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        onTap: () => onApplyEditedUrl(editController.text),
                        child: Text(
                          'Apply',
                          style: typography.labelMedium.copyWith(
                            color: colors.vanilla,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
          if (diff.wasModified) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ChoiceChip(
                  label: Text(
                    'Cleaned (-${diff.removedParams.length} trackers)',
                  ),
                  selected: useCleaned,
                  onSelected: (_) => onToggleUseCleaned(true),
                ),
                ChoiceChip(
                  label: const Text('Original'),
                  selected: !useCleaned,
                  onSelected: (_) => onToggleUseCleaned(false),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Removed: ${diff.removedParams.map((p) => p.key).join(', ')}',
              style: typography.bodySmall,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildVirusTotalTile(BuildContext context, VirusTotalResult vt) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final hasHits = vt.totalDetections > 0;
    final accent = vt.errorMessage != null
        ? colors.warning
        : (hasHits ? colors.error : colors.success);

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 14,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(Icons.security_rounded, size: 18, color: accent),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              vt.errorMessage ??
                  (vt.notFound
                      ? 'VirusTotal: URL not yet indexed.'
                      : 'VirusTotal: ${vt.malicious} malicious, ${vt.suspicious} suspicious, ${vt.harmless} harmless'),
              style: typography.bodySmall.copyWith(
                color: hasHits ? colors.error : colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutomationNotice(
    BuildContext context,
    DomainAutomation automation,
  ) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final isBlock = automation.action == AutomationAction.block;

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 14,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Icon(
            isBlock ? Icons.block_rounded : Icons.alt_route_rounded,
            size: 18,
            color: isBlock ? colors.error : colors.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isBlock
                  ? 'Domain Automation: "${automation.domain}" is set to Block.'
                  : 'Domain Automation: "${automation.domain}" prefers ${automation.targetLabel ?? automation.targetPackage ?? 'configured app'}.',
              style: typography.bodySmall.copyWith(
                color: isBlock ? colors.error : colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEvidenceSection(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 18,
      padding: const EdgeInsets.all(Dimens.mediumPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield_outlined, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Text(
                'Evidence & Signals (${risk.evidences.length})',
                style: typography.titleSmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...risk.evidences.map((e) {
            final (severityColor, severityIcon) = switch (e.severity) {
              RiskLevel.low => (colors.success, Icons.check_circle_outline),
              RiskLevel.medium => (colors.warning, Icons.warning_amber_rounded),
              RiskLevel.high => (colors.brown, Icons.gpp_maybe_outlined),
              RiskLevel.critical => (colors.error, Icons.dangerous_outlined),
            };
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: NeuSurface(
                style: NeuStyle.raised,
                radius: 12,
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: severityColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        severityIcon,
                        size: 16,
                        color: severityColor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.title,
                            style: typography.titleSmall.copyWith(
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            e.detail,
                            style: typography.bodySmall.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNetworkSection(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final result = networkResult;
    if (result == null) {
      return NeuSurface(
        style: NeuStyle.pressed,
        radius: 16,
        padding: const EdgeInsets.all(Dimens.mediumPadding),
        child: Row(
          children: [
            Icon(Icons.privacy_tip_outlined, size: 18, color: colors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Zero-network mode active. Tap "Inspect Destination" to trace redirects, TLS, and page title on-device.',
                style: typography.bodySmall.copyWith(
                  color: colors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 18,
      padding: const EdgeInsets.all(Dimens.mediumPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.radar, size: 18, color: colors.primary),
              const SizedBox(width: 8),
              Text('Destination Inspection', style: typography.titleSmall),
            ],
          ),
          const SizedBox(height: 12),
          if (result.errorMessage != null) ...[
            NeuSurface(
              style: NeuStyle.flat,
              color: colors.error.withValues(alpha: 0.12),
              radius: 12,
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Icon(Icons.error_outline, size: 18, color: colors.error),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      result.errorMessage!,
                      style: typography.bodySmall.copyWith(
                        color: colors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (result.hops.isNotEmpty) ...[
            Text(
              'Redirect Hops (${result.hops.length})',
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 8),
            ...result.hops.map((h) {
              final statusColor = h.statusCode >= 200 && h.statusCode < 300
                  ? colors.success
                  : (h.statusCode >= 300 && h.statusCode < 400
                      ? colors.warning
                      : colors.error);
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: NeuSurface(
                  style: NeuStyle.raised,
                  radius: 12,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${h.statusCode}',
                          style: typography.labelSmall.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SelectableText(
                          h.url,
                          style: typography.bodySmall.copyWith(
                            fontFamily: 'monospace',
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
          if (result.isNonHtmlDownload) ...[
            const SizedBox(height: 6),
            NeuSurface(
              style: NeuStyle.flat,
              color: colors.error.withValues(alpha: 0.12),
              radius: 12,
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.file_download_outlined,
                    size: 18,
                    color: colors.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Download Warning: Content-Type "${result.contentType ?? 'unknown'}"'
                      '${result.contentDisposition != null ? ' (${result.contentDisposition})' : ''}',
                      style: typography.bodySmall.copyWith(
                        color: colors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (result.metadata != null &&
              (result.metadata!.title != null ||
                  result.metadata!.ogTitle != null ||
                  result.metadata!.description != null ||
                  result.metadata!.canonicalUrl != null)) ...[
            const SizedBox(height: 8),
            Text(
              'Page Metadata',
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 8),
            NeuSurface(
              style: NeuStyle.raised,
              radius: 14,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (result.metadata!.title != null)
                    _metaRow(context, 'Title', result.metadata!.title!),
                  if (result.metadata!.ogTitle != null &&
                      result.metadata!.ogTitle != result.metadata!.title)
                    _metaRow(context, 'OG Title', result.metadata!.ogTitle!),
                  if (result.metadata!.description != null)
                    _metaRow(
                      context,
                      'Description',
                      result.metadata!.description!,
                    ),
                  if (result.metadata!.canonicalUrl != null)
                    _metaRow(
                      context,
                      'Canonical',
                      result.metadata!.canonicalUrl!,
                    ),
                ],
              ),
            ),
          ],
          if (result.tlsSummary != null) ...[
            const SizedBox(height: 10),
            Text(
              'TLS Certificate',
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 8),
            NeuSurface(
              style: NeuStyle.raised,
              radius: 14,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lock_outline, size: 16, color: colors.success),
                      const SizedBox(width: 6),
                      Text(
                        'Verified TLS Handshake',
                        style: typography.labelMedium.copyWith(
                          color: colors.success,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _metaRow(context, 'Issuer', result.tlsSummary!.issuer),
                  _metaRow(
                    context,
                    'Valid Until',
                    result.tlsSummary!.endValidity
                        .toIso8601String()
                        .split('T')
                        .first,
                  ),
                ],
              ),
            ),
          ],
          if (result.resolvedIps.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'DNS Resolution',
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 8),
            NeuSurface(
              style: NeuStyle.raised,
              radius: 14,
              padding: const EdgeInsets.all(12),
              child: _metaRow(context, 'IPs', result.resolvedIps.join(', ')),
            ),
          ],
          if (result.resources != null && !result.resources!.isEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'Extracted Page Resources',
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 8),
            NeuSurface(
              style: NeuStyle.raised,
              radius: 14,
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _metaRow(
                    context,
                    'Links',
                    '${result.resources!.outboundLinks.length} found',
                  ),
                  if (result.resources!.downloadableFiles.isNotEmpty)
                    _metaRow(
                      context,
                      'Downloads',
                      result.resources!.downloadableFiles.take(3).join('\n'),
                    ),
                  if (result.resources!.emails.isNotEmpty)
                    _metaRow(
                      context,
                      'Emails',
                      result.resources!.emails.take(3).join(', '),
                    ),
                  if (result.resources!.phones.isNotEmpty)
                    _metaRow(
                      context,
                      'Phones',
                      result.resources!.phones.take(3).join(', '),
                    ),
                  if (result.resources!.jsonLdTypes.isNotEmpty)
                    _metaRow(
                      context,
                      'JSON-LD',
                      result.resources!.jsonLdTypes.join(', '),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _metaRow(BuildContext context, String label, String value) {
    final typography = context.appTypography;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 84,
            child: Text(
              label,
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: typography.bodySmall.copyWith(color: colors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownSection(BuildContext context) {
    return _CollapsibleComponentsSection(
      parsed: parsed,
      onRemoveQueryParam: onRemoveQueryParam,
    );
  }

  Widget _buildBottomActionBar(
    BuildContext context,
    List<HandoffTarget> browsers,
    List<HandoffTarget> nativeApps,
  ) {
    final colors = context.appColors;
    final allTargets = [...browsers, ...nativeApps];
    final primaryBrowser = _pickDefaultBrowser(browsers) ??
        (allTargets.isNotEmpty ? allTargets.first : null);
    final canOpen = parsed.isValid && primaryBrowser != null;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        Dimens.largePadding,
        Dimens.mediumPadding,
        Dimens.largePadding,
        Dimens.largePadding,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceLight,
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Semantics(
              button: true,
              label: 'Copy URL',
              child: Tooltip(
                message: 'Copy URL',
                child: NeuSurface(
                  style: NeuStyle.raised,
                  radius: 16,
                  padding: const EdgeInsets.all(14),
                  onTap: activeUrl.isEmpty
                      ? null
                      : () {
                          Clipboard.setData(ClipboardData(text: activeUrl));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('URL copied to clipboard'),
                            ),
                          );
                        },
                  child: Icon(
                    Icons.copy_rounded,
                    size: 20,
                    color: activeUrl.isEmpty
                        ? colors.textTertiary
                        : colors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Semantics(
              button: true,
              label: 'Share URL',
              child: Tooltip(
                message: 'Share URL',
                child: NeuSurface(
                  style: NeuStyle.raised,
                  radius: 16,
                  padding: const EdgeInsets.all(14),
                  onTap: activeUrl.isEmpty ? null : onShareUrl,
                  child: Icon(
                    Icons.share_rounded,
                    size: 20,
                    color: activeUrl.isEmpty
                        ? colors.textTertiary
                        : colors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppSplitButton<HandoffTarget>(
                label: primaryBrowser != null
                    ? 'Open ${primaryBrowser.label}'
                    : 'No Browser',
                color: colors.primary,
                enabled: canOpen,
                leadingIcon: primaryBrowser != null
                    ? _buildTargetIcon(
                        context,
                        primaryBrowser,
                        Icons.public,
                        size: 20,
                      )
                    : null,
                items: allTargets
                    .map(
                      (t) => SplitDropdownItem<HandoffTarget>(
                        value: t,
                        label: t.label,
                        subtitle: t.packageName,
                        leading: _buildTargetIcon(
                          context,
                          t,
                          t.isBrowser ? Icons.public : Icons.open_in_new,
                          size: 28,
                        ),
                      ),
                    )
                    .toList(),
                onPrimaryPressed: primaryBrowser != null
                    ? () => onOpenTarget(primaryBrowser)
                    : null,
                onItemSelected: onOpenTarget,
              ),
            ),
          ],
        ),
      ),
    );
  }

  HandoffTarget? _pickDefaultBrowser(List<HandoffTarget> browsers) {
    if (browsers.isEmpty) return null;
    for (final b in browsers) {
      if (b.packageName == 'com.android.chrome') return b;
    }
    return browsers.first;
  }

  Widget _buildTargetIcon(
    BuildContext context,
    HandoffTarget target,
    IconData fallback, {
    double size = 32,
  }) {
    final bytes = target.iconBytes;
    if (bytes == null || bytes.isEmpty) {
      return Icon(fallback, size: size * 0.7, color: context.appColors.primary);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.memory(
        bytes,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Icon(
          fallback,
          size: size * 0.7,
          color: context.appColors.primary,
        ),
      ),
    );
  }
}

class _CollapsibleComponentsSection extends StatefulWidget {
  const _CollapsibleComponentsSection({
    required this.parsed,
    required this.onRemoveQueryParam,
  });

  final ParsedUrl parsed;
  final ValueChanged<int> onRemoveQueryParam;

  @override
  State<_CollapsibleComponentsSection> createState() =>
      _CollapsibleComponentsSectionState();
}

class _CollapsibleComponentsSectionState
    extends State<_CollapsibleComponentsSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final parsed = widget.parsed;

    return NeuSurface(
      style: NeuStyle.pressed,
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => setState(() => _expanded = !_expanded),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Dimens.mediumPadding,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'URL Components & Query Parameters',
                        style: typography.titleSmall,
                      ),
                    ),
                    Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Dimens.mediumPadding,
                0,
                Dimens.mediumPadding,
                Dimens.mediumPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _kvRow(context, 'Scheme', parsed.scheme),
                  _kvRow(context, 'Host', parsed.host),
                  if (parsed.isPunycode || parsed.hasNonAsciiHost)
                    _kvRow(context, 'Decoded IDN', parsed.decodedHost),
                  if (parsed.hasUserInfo)
                    _kvRow(context, 'Userinfo', parsed.userInfo),
                  if (parsed.port != null)
                    _kvRow(context, 'Port', parsed.port.toString()),
                  if (parsed.path.isNotEmpty)
                    _kvRow(context, 'Path', parsed.path),
                  if (parsed.fragment.isNotEmpty)
                    _kvRow(context, 'Fragment', parsed.fragment),
                  if (parsed.queryParams.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Query Parameters (${parsed.queryParams.length})',
                      style: typography.labelMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(parsed.queryParams.length, (idx) {
                      final p = parsed.queryParams[idx];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.key,
                                    style: typography.labelMedium.copyWith(
                                      color: colors.textPrimary,
                                    ),
                                  ),
                                  if (p.value.isNotEmpty)
                                    Text(
                                      p.value,
                                      style: typography.bodySmall.copyWith(
                                        fontFamily: 'monospace',
                                        color: colors.textSecondary,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            NeuSurface(
                              style: NeuStyle.raised,
                              radius: 10,
                              padding: const EdgeInsets.all(6),
                              onTap: () => widget.onRemoveQueryParam(idx),
                              child: Icon(
                                Icons.close_rounded,
                                size: 16,
                                color: colors.error,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _kvRow(BuildContext context, String label, String value) {
    final typography = context.appTypography;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(
              label,
              style: typography.labelMedium.copyWith(color: colors.textPrimary),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
