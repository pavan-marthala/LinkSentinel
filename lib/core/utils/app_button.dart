import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_neumorphism.dart';

class AppButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final double? width;
  final double borderRadius;
  final Widget? icon;
  final BoxBorder? side;
  final bool isLoading;
  final NeuStyle neuStyle;

  const AppButton({
    super.key,
    required this.text,
    required this.color,
    this.onPressed,
    this.padding,
    this.textStyle,
    this.width,
    this.borderRadius = 24.0,
    this.icon,
    this.side,
    this.isLoading = false,
    this.neuStyle = NeuStyle.raised,
  });

  @override
  Widget build(BuildContext context) {
    final fg = color.computeLuminance() > 0.5
        ? const Color(0xFF282B4A)
        : context.appColors.vanilla;

    final buttonContent = NeuSurface(
      style: neuStyle,
      color: color,
      radius: borderRadius,
      onTap: isLoading ? null : onPressed,
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: Row(
        mainAxisSize: width != null ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading) ...[
            SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: fg),
            ),
            const SizedBox(width: 12),
          ],
          if (!isLoading && icon != null) ...[
            icon!,
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              text,
              style:
                  textStyle ??
                  TextStyle(
                    color: fg,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );

    if (width != null || side != null) {
      return Container(
        width: width,
        decoration: side != null
            ? BoxDecoration(
                border: side,
                borderRadius: BorderRadius.circular(borderRadius),
              )
            : null,
        child: buttonContent,
      );
    }

    return buttonContent;
  }
}
