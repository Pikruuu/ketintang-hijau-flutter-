import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Gradient hero banner card used on Dashboard Lahan (full) and Kontrol Irigasi (compact).
class HeroStatusCard extends StatelessWidget {
  const HeroStatusCard({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.icon = Icons.eco_outlined,
    this.compact = false,
    this.gradient = AppColors.heroGradient,
    this.onTap,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final IconData icon;
  final bool compact;
  final Gradient gradient;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final padding = compact
        ? const EdgeInsets.symmetric(horizontal: 18, vertical: 16)
        : const EdgeInsets.all(18);
    final iconBoxPadding = compact ? 10.0 : 14.0;
    final iconBoxRadius = compact ? AppRadius.md : 14.0;
    final iconSize = compact ? 20.0 : 26.0;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppRadius.xl),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        eyebrow,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.captionMicro.copyWith(
                          color: AppColors.textOnDark.withValues(alpha: 0.9),
                        ),
                      ),
                      SizedBox(height: compact ? 2 : 4),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: (compact
                                ? AppTypography.headingSection
                                : AppTypography.kpiLarge)
                            .copyWith(color: AppColors.textOnDark),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.captionMicro.copyWith(
                            color: AppColors.textOnDark.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.all(iconBoxPadding),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: compact ? 0.18 : 0.16),
                    borderRadius: BorderRadius.circular(iconBoxRadius),
                  ),
                  child: Icon(
                    icon,
                    size: iconSize,
                    color: AppColors.textOnDark,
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
