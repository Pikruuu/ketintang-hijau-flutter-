import 'package:flutter/material.dart';
import 'app_tokens.dart';
import 'app_toggle_switch.dart';

/// Interactive irrigation actuator card with toggle switch and target progress bar.
class ActuatorCard extends StatelessWidget {
  const ActuatorCard({
    super.key,
    required this.title,
    required this.statusText,
    required this.isActive,
    required this.onToggle,
    required this.metricLabel,
    required this.metricValue,
    required this.progress,
    this.icon = Icons.water_drop_outlined,
    this.activeColor = AppColors.brandPrimary,
    this.activeStatusColor = AppColors.statusSuccess,
    this.inactiveColor = AppColors.textMuted,
    this.iconBackgroundColor = AppColors.brandSoft,
    this.onTap,
  });

  final String title;
  final String statusText;
  final bool isActive;
  final ValueChanged<bool>? onToggle;
  final String metricLabel;
  final String metricValue;

  /// Value between 0.0 and 1.0 representing the progress fill width.
  final double progress;
  final IconData icon;
  final Color activeColor;
  final Color activeStatusColor;
  final Color inactiveColor;
  final Color iconBackgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final statusColor = isActive ? activeStatusColor : inactiveColor;
    final barColor = isActive ? activeColor : inactiveColor;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: iconBackgroundColor,
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                            ),
                            child: Icon(icon, size: 18, color: activeColor),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.headingCardTitle,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  statusText,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.labelSmall
                                      .copyWith(color: statusColor),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    AppToggleSwitch(
                      value: isActive,
                      onChanged: onToggle,
                      activeColor: activeColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        metricLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.captionMicro
                            .copyWith(color: AppColors.textSecondary),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      metricValue,
                      style: AppTypography.labelSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  child: Container(
                    height: 6,
                    width: double.infinity,
                    color: AppColors.bgSurfaceSubtle,
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: clampedProgress,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: 6,
                        decoration: BoxDecoration(
                          color: barColor,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
