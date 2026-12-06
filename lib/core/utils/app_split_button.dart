import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_neumorphism.dart';

class SplitDropdownItem<T> {
  const SplitDropdownItem({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
  });

  final T value;
  final String label;
  final String? subtitle;
  final Widget? leading;
}

/// Neumorphic split action button: primary action on the left + dropdown picker on the right.
class AppSplitButton<T> extends StatelessWidget {
  const AppSplitButton({
    super.key,
    required this.label,
    required this.color,
    required this.items,
    required this.onPrimaryPressed,
    required this.onItemSelected,
    this.leadingIcon,
    this.borderRadius = 18.0,
    this.enabled = true,
  });

  final String label;
  final Color color;
  final List<SplitDropdownItem<T>> items;
  final VoidCallback? onPrimaryPressed;
  final ValueChanged<T> onItemSelected;
  final Widget? leadingIcon;
  final double borderRadius;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;
    final fg = color.computeLuminance() > 0.5
        ? const Color(0xFF282B4A)
        : colors.vanilla;

    return NeuSurface(
      style: enabled ? NeuStyle.raised : NeuStyle.flat,
      color: enabled ? color : colors.surfaceDark,
      radius: borderRadius,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(borderRadius),
                  ),
                  onTap: enabled ? onPrimaryPressed : null,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (leadingIcon != null) ...[
                          leadingIcon!,
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: typography.button.copyWith(
                              color: enabled ? fg : colors.textTertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (items.isNotEmpty) ...[
              VerticalDivider(
                width: 1,
                thickness: 1,
                indent: 10,
                endIndent: 10,
                color: (enabled ? fg : colors.textTertiary).withValues(
                  alpha: 0.25,
                ),
              ),
              PopupMenuButton<T>(
                enabled: enabled,
                tooltip: 'Choose browser',
                onSelected: onItemSelected,
                offset: const Offset(0, -12),
                itemBuilder: (context) => items
                    .map(
                      (item) => PopupMenuItem<T>(
                        value: item.value,
                        child: Row(
                          children: [
                            if (item.leading != null) ...[
                              item.leading!,
                              const SizedBox(width: 12),
                            ],
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    item.label,
                                    style: typography.titleSmall,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (item.subtitle != null)
                                    Text(
                                      item.subtitle!,
                                      style: typography.bodySmall,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: enabled ? fg : colors.textTertiary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
