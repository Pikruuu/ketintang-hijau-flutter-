import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Data model for a single quick action button.
class QuickActionData {
  const QuickActionData({
    required this.label,
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.brandPrimary,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final Color iconColor;
}

/// Horizontal row of elevated circular quick action buttons (Siram, Grafik, Kontrol, Laporan).
class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({
    super.key,
    required this.actions,
  });

  final List<QuickActionData> actions;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((action) {
        return GestureDetector(
          onTap: action.onTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.bgSurface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderSubtle, width: 1),
                  boxShadow: AppShadows.card,
                ),
                alignment: Alignment.center,
                child: Icon(
                  action.icon,
                  size: 20,
                  color: action.iconColor,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                action.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.captionMicro
                    .copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
