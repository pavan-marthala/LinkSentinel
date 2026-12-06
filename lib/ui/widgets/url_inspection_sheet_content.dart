import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/inspection/risk_evaluator.dart';
import '../../core/inspection/url_cleaner.dart';
import '../../core/inspection/url_parser.dart';
import '../../core/network/network_inspector.dart';
import '../../core/platform/android_bridge.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_text_field.dart';
import '../../core/utils/dimens.dart';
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
    required this.isEditing,
    required this.editController,
    required this.isInspectingNetwork,
    required this.networkResult,
    required this.targets,
    required this.onToggleUseCleaned,
    required this.onToggleEdit,
    required this.onApplyEditedUrl,
    required this.onRemoveQueryParam,
    required this.onInspectDestination,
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
  final bool isEditing;
  final TextEditingController editController;
  final bool isInspectingNetwork;
  final NetworkInspectionResult? networkResult;
  final List<HandoffTarget> targets;
  final ValueChanged<bool> onToggleUseCleaned;
  final VoidCallback onToggleEdit;
  final ValueChanged<String> onApplyEditedUrl;
  final ValueChanged<int> onRemoveQueryParam;
  final VoidCallback onInspectDestination;
  final ValueChanged<HandoffTarget> onOpenTarget;
  final VoidCallback onShareUrl;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final browsers = targets.where((t) => t.isBrowser).toList();
    final nativeApps = targets.where((t) => !t.isBrowser).toList();

    return ListView(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(
        Dimens.largePadding,
        Dimens.padding,
        Dimens.largePadding,
        Dimens.veryLargePadding,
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
          style: typography.bodyMedium.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: Dimens.mediumPadding),
        _buildUrlCard(context),
        const SizedBox(height: Dimens.mediumPadding),
        _buildQuickActions(context),
        const SizedBox(height: Dimens.largePadding),
        if (risk.evidences.isNotEmpty) ...[
          Text('Evidence & Signals', style: typography.titleSmall),
          const SizedBox(height: Dimens.padding),
          ...risk.evidences.map(
            (e) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: ListTile(
                dense: true,
                title: Text(e.title, style: typography.titleSmall),
                subtitle: Text(e.detail, style: typography.bodySmall),
              ),
            ),
          ),
          const SizedBox(height: Dimens.mediumPadding),
        ],
        if (parsed.isValid) ...[
          _buildNetworkSection(context),
          const SizedBox(height: Dimens.mediumPadding),
          _buildBreakdownSection(context),
          const SizedBox(height: Dimens.largePadding),
        ],
        _buildHandoffSection(context, browsers, nativeApps),
      ],
    );
  }

  Widget _buildUrlCard(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    return Card(
      color: colors.surfaceDark,
      child: Padding(
        padding: const EdgeInsets.all(Dimens.mediumPadding),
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
                TextButton.icon(
                  onPressed: onToggleEdit,
                  icon: Icon(isEditing ? Icons.check : Icons.edit, size: 16),
                  label: Text(isEditing ? 'Done' : 'Edit'),
                ),
              ],
            ),
            if (isEditing) ...[
              AppTextField(
                controller: editController,
                maxLines: 3,
                minLines: 1,
                hintText: 'Enter URL',
                onSubmitted: onApplyEditedUrl,
              ),
              const SizedBox(height: Dimens.padding),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.tonal(
                  onPressed: () => onApplyEditedUrl(editController.text),
                  child: const Text('Apply Edit'),
                ),
              ),
            ] else
              SelectableText(
                activeUrl.isEmpty ? '(empty)' : activeUrl,
                style: typography.bodyMedium.copyWith(
                  fontFamily: 'monospace',
                  color: colors.textPrimary,
                ),
              ),
            if (diff.wasModified) ...[
              const Divider(height: 16),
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
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: activeUrl.isEmpty
              ? null
              : () {
                  Clipboard.setData(ClipboardData(text: activeUrl));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('URL copied to clipboard')),
                  );
                },
          icon: const Icon(Icons.copy, size: 18),
          label: const Text('Copy'),
        ),
        OutlinedButton.icon(
          onPressed: activeUrl.isEmpty ? null : onShareUrl,
          icon: const Icon(Icons.share, size: 18),
          label: const Text('Share'),
        ),
        FilledButton.tonalIcon(
          onPressed: (!parsed.isValid || isInspectingNetwork)
              ? null
              : onInspectDestination,
          icon: isInspectingNetwork
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.radar, size: 18),
          label: Text(
            isInspectingNetwork ? 'Inspecting...' : 'Inspect Destination',
          ),
        ),
      ],
    );
  }

  Widget _buildNetworkSection(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final result = networkResult;
    if (result == null) {
      return Text(
        'Zero-network mode active. Tap "Inspect Destination" to trace redirects, TLS, and page title on-device.',
        style: typography.bodySmall,
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Dimens.mediumPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Destination Inspection', style: typography.titleSmall),
            const SizedBox(height: 6),
            if (result.errorMessage != null)
              Text(
                result.errorMessage!,
                style: typography.bodySmall.copyWith(color: colors.error),
              ),
            if (result.hops.isNotEmpty) ...[
              Text(
                'Redirect Hops (${result.hops.length}):',
                style: typography.labelMedium,
              ),
              const SizedBox(height: 4),
              ...result.hops.map(
                (h) => Text(
                  '• [${h.statusCode}] ${h.url}',
                  style: typography.bodySmall.copyWith(
                    fontFamily: 'monospace',
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
            if (result.isNonHtmlDownload) ...[
              const SizedBox(height: 8),
              Text(
                'Download Warning: Content-Type "${result.contentType ?? 'unknown'}"'
                '${result.contentDisposition != null ? ' (${result.contentDisposition})' : ''}',
                style: typography.bodySmall.copyWith(
                  color: colors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (result.metadata != null) ...[
              const SizedBox(height: 8),
              if (result.metadata!.title != null)
                Text('Title: ${result.metadata!.title}', style: typography.bodyMedium),
              if (result.metadata!.ogTitle != null &&
                  result.metadata!.ogTitle != result.metadata!.title)
                Text('OG Title: ${result.metadata!.ogTitle}', style: typography.bodyMedium),
              if (result.metadata!.description != null)
                Text('Description: ${result.metadata!.description}', style: typography.bodySmall),
              if (result.metadata!.canonicalUrl != null)
                Text('Canonical: ${result.metadata!.canonicalUrl}', style: typography.bodySmall),
            ],
            if (result.tlsSummary != null) ...[
              const SizedBox(height: 8),
              Text('TLS Issuer: ${result.tlsSummary!.issuer}', style: typography.bodySmall),
              Text(
                'TLS Valid Until: ${result.tlsSummary!.endValidity.toIso8601String().split('T').first}',
                style: typography.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownSection(BuildContext context) {
    final typography = context.appTypography;
    return ExpansionTile(
      title: Text(
        'URL Components & Query Parameters',
        style: typography.titleSmall,
      ),
      tilePadding: EdgeInsets.zero,
      children: [
        _kvRow(context, 'Scheme', parsed.scheme),
        if (parsed.hasUserInfo) _kvRow(context, 'Userinfo', parsed.userInfo),
        _kvRow(context, 'Host', parsed.host),
        if (parsed.isPunycode || parsed.hasNonAsciiHost)
          _kvRow(context, 'Decoded IDN', parsed.decodedHost),
        if (parsed.port != null) _kvRow(context, 'Port', parsed.port.toString()),
        if (parsed.path.isNotEmpty) _kvRow(context, 'Path', parsed.path),
        if (parsed.fragment.isNotEmpty) _kvRow(context, 'Fragment', parsed.fragment),
        if (parsed.queryParams.isNotEmpty) ...[
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Query Parameters (tap delete to strip):',
              style: typography.labelMedium,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: List.generate(parsed.queryParams.length, (idx) {
              final p = parsed.queryParams[idx];
              return InputChip(
                label: Text('${p.key}=${p.value}'),
                onDeleted: () => onRemoveQueryParam(idx),
              );
            }),
          ),
        ],
      ],
    );
  }

  Widget _kvRow(BuildContext context, String label, String value) {
    final typography = context.appTypography;
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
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

  Widget _buildHandoffSection(
    BuildContext context,
    List<HandoffTarget> browsers,
    List<HandoffTarget> nativeApps,
  ) {
    final typography = context.appTypography;
    final colors = context.appColors;
    if (targets.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(Dimens.mediumPadding),
          child: Text(
            'No external browsers discovered on this device. Use Copy or Share above.',
            style: typography.bodyMedium,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (nativeApps.isNotEmpty) ...[
          Text('Compatible Native Apps', style: typography.titleSmall),
          const SizedBox(height: 6),
          ...nativeApps.map(
            (t) => ListTile(
              leading: Icon(Icons.open_in_new, color: colors.primary),
              title: Text(t.label, style: typography.titleSmall),
              subtitle: Text(t.packageName, style: typography.bodySmall),
              onTap: parsed.isValid ? () => onOpenTarget(t) : null,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Text('Open in Browser', style: typography.titleSmall),
        const SizedBox(height: 6),
        ...browsers.map(
          (t) => ListTile(
            leading: Icon(Icons.public, color: colors.primary),
            title: Text(t.label, style: typography.titleSmall),
            subtitle: Text(t.packageName, style: typography.bodySmall),
            onTap: parsed.isValid ? () => onOpenTarget(t) : null,
          ),
        ),
      ],
    );
  }
}
