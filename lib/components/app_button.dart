import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Visual style variants for [AppButton].
enum AppButtonVariant {
  primary,
  secondary,
  danger,
}

/// Primary, Secondary, and Danger action button from AgroPulse Design System.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isExpanded = true,
    this.height = 48,
    this.leadingIcon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isExpanded;
  final double height;
  final IconData? leadingIcon;
  final bool isLoading;

  Color get _backgroundColor {
    switch (variant) {
      case AppButtonVariant.primary:
        return AppColors.brandPrimary;
      case AppButtonVariant.secondary:
        return AppColors.bgSurface;
      case AppButtonVariant.danger:
        return AppColors.statusDanger;
    }
  }

  Color get _foregroundColor {
    switch (variant) {
      case AppButtonVariant.primary:
      case AppButtonVariant.danger:
        return AppColors.textOnDark;
      case AppButtonVariant.secondary:
        return AppColors.textPrimary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null || isLoading;
    final fg = _foregroundColor;

    final child = Material(
      color: isDisabled ? _backgroundColor.withValues(alpha: 0.6) : _backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: variant == AppButtonVariant.secondary
            ? const BorderSide(color: AppColors.borderSubtle, width: 1.5)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isDisabled ? null : onPressed,
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          alignment: Alignment.center,
          child: isLoading
              ? SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(fg),
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: 18, color: fg),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headingCardTitle.copyWith(color: fg),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );

    if (isExpanded) {
      return SizedBox(width: double.infinity, child: child);
    }
    return child;
  }
}
