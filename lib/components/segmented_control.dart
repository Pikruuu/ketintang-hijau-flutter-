import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Option item for [AppSegmentedControl].
class SegmentedOption<T> {
  const SegmentedOption({
    required this.value,
    required this.label,
  });

  final T value;
  final String label;
}

/// Interactive segmented control used for both Period ("Hari Ini / 7 Hari / 30 Hari")
/// and Mode ("Otomatis / Manual / Hemat Air").
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    this.height = 40,
  });

  final List<SegmentedOption<T>> options;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.bgSurfaceSubtle,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: options.map((option) {
          final isSelected = option.value == selectedValue;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(option.value),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeInOut,
                height: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      isSelected ? AppColors.brandPrimary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Text(
                  option.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: isSelected
                      ? AppTypography.labelSmall
                          .copyWith(color: AppColors.textOnDark)
                      : AppTypography.bodyMedium
                          .copyWith(color: AppColors.textSecondary),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
