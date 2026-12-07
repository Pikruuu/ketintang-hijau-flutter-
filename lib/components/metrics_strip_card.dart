import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Single metric column inside [MetricsStripCard].
class MetricStripItem {
  const MetricStripItem({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;
}

/// Horizontal summary strip card used for:
/// - "Rata-rata Bulan Ini" (4 columns, [labelFirst] = true)
/// - Irrigation metrics strip (3 columns, [labelFirst] = false)
class MetricsStripCard extends StatelessWidget {
  const MetricsStripCard({
    super.key,
    required this.items,
    this.labelFirst = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  });

  final List<MetricStripItem> items;
  final bool labelFirst;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: items.map((item) {
          final labelWidget = Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.captionMicro,
          );
          final valueWidget = Text(
            item.value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headingCardTitle.copyWith(
              color: item.valueColor ?? AppColors.textPrimary,
            ),
          );

          return Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: labelFirst
                  ? [labelWidget, const SizedBox(height: 2), valueWidget]
                  : [valueWidget, const SizedBox(height: 2), labelWidget],
            ),
          );
        }).toList(),
      ),
    );
  }
}
