import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'app_neumorphism.dart';

/// Soft-UI (neumorphic) toggle switch with a recessed track and raised sliding thumb.
class NeuSwitch extends StatelessWidget {
  const NeuSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.width = 56,
    this.height = 32,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final enabled = onChanged != null;
    final thumbSize = height - 8;

    return Semantics(
      toggled: value,
      enabled: enabled,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onChanged!(!value) : null,
        child: Opacity(
          opacity: enabled ? 1.0 : 0.55,
          child: SizedBox(
            width: width,
            height: height,
            child: NeuSurface(
              style: NeuStyle.pressed,
              radius: 999,
              distance: 4,
              blur: 8,
              // color: value ? c.primary.withValues(alpha: 0.18) : c.surfaceLight,
              padding: const EdgeInsets.all(4),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: SizedBox(
                  width: thumbSize,
                  height: thumbSize,
                  child: NeuSurface(
                    style: NeuStyle.raised,
                    radius: 999,
                    distance: 3,
                    blur: 6,
                    color: value ? c.primary : c.secondary,
                    child: SizedBox(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
