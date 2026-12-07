import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Crop cycle progress card (e.g. "Siklus Tanam: Paprika", 40%, "Hari ke-24 dari 60").
class CropCycleCard extends StatelessWidget {
  const CropCycleCard({
    super.key,
    required this.title,
    required this.progress,
    required this.subtitle,
    this.percentageLabel,
    this.progressColor = AppColors.brandPrimary,
    this.onTap,
  });

  final String title;

  /// Value between 0.0 and 1.0.
  final double progress;
  final String subtitle;
  final String? percentageLabel;
  final Color progressColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    final resolvedPercent =
        percentageLabel ?? '${(clamped * 100).round()}%';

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headingCardTitle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      resolvedPercent,
                      style: AppTypography.labelSmall
                          .copyWith(color: progressColor),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.full),
                  child: Container(
                    height: 8,
                    width: double.infinity,
                    color: AppColors.bgSurfaceSubtle,
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: clamped,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: 8,
                        decoration: BoxDecoration(
                          color: progressColor,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.captionMicro
                      .copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
