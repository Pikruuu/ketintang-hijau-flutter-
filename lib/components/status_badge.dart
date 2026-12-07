import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Semantic tone variants for [StatusBadge].
enum StatusBadgeTone {
  success,
  info,
  warning,
  danger,
  neutral,
}

/// Compact pill badge for pump, sensor, and sync states.
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.tone = StatusBadgeTone.success,
    this.showDot = true,
    this.backgroundColor,
    this.foregroundColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  });

  final String label;
  final StatusBadgeTone tone;
  final bool showDot;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsetsGeometry padding;

  Color get _resolvedBg {
    if (backgroundColor != null) return backgroundColor!;
    switch (tone) {
      case StatusBadgeTone.success:
        return AppColors.statusSuccessSoft;
      case StatusBadgeTone.info:
        return AppColors.statusInfoSoft;
      case StatusBadgeTone.warning:
        return AppColors.statusWarningSoft;
      case StatusBadgeTone.danger:
        return AppColors.statusDangerSoft;
      case StatusBadgeTone.neutral:
        return AppColors.bgSurfaceSubtle;
    }
  }

  Color get _resolvedFg {
    if (foregroundColor != null) return foregroundColor!;
    switch (tone) {
      case StatusBadgeTone.success:
        return AppColors.statusSuccess;
      case StatusBadgeTone.info:
        return AppColors.statusInfo;
      case StatusBadgeTone.warning:
        return AppColors.statusWarning;
      case StatusBadgeTone.danger:
        return AppColors.statusDanger;
      case StatusBadgeTone.neutral:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final fg = _resolvedFg;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: _resolvedBg,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: fg,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(color: fg),
          ),
        ],
      ),
    );
  }
}
