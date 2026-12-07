import 'package:material_ui/material_ui.dart';

import '../../../../../theme/app_theme.dart';
import '../../../data/model/inspection_models.dart';

class RiskBadge extends StatelessWidget {
  const RiskBadge({super.key, required this.level});

  final RiskLevel level;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final typography = context.appTypography;

    final (label, color, icon) = switch (level) {
      RiskLevel.low => (
        'LOW RISK',
        colors.success,
        Icons.verified_user_outlined,
      ),
      RiskLevel.medium => (
        'MEDIUM RISK',
        colors.warning,
        Icons.warning_amber_rounded,
      ),
      RiskLevel.high => (
        'HIGH RISK',
        colors.brown,
        Icons.gpp_maybe_outlined,
      ),
      RiskLevel.critical => (
        'CRITICAL RISK',
        colors.error,
        Icons.dangerous_outlined,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: typography.labelMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
