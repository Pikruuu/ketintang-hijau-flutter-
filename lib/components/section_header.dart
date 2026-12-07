import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Section heading with optional trailing action link (e.g. "Lihat Grafik ->").
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.actionIcon = Icons.arrow_forward_rounded,
    this.onActionTap,
  });

  final String title;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headingSection,
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onActionTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel!,
                  style: AppTypography.labelSmall
                      .copyWith(color: AppColors.brandPrimary),
                ),
                if (actionIcon != null) ...[
                  const SizedBox(width: 4),
                  Icon(
                    actionIcon,
                    size: 14,
                    color: AppColors.brandPrimary,
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
