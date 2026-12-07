import 'package:flutter/material.dart';
import 'app_button.dart';
import 'app_tokens.dart';

/// Reusable modal dialog matching all 4 AgroPulse modal designs:
/// - Modal Konfirmasi Pompa (with warning icon + 2 buttons)
/// - Modal Notifikasi (title + body + 1 button)
/// - Modal Export Data (title + body + 1 button)
/// - Modal Hubungi Tim (title + body + 1 button)
class AppModalDialog extends StatelessWidget {
  const AppModalDialog({
    super.key,
    required this.title,
    required this.description,
    required this.primaryLabel,
    required this.onPrimaryPressed,
    this.primaryVariant = AppButtonVariant.primary,
    this.secondaryLabel,
    this.onSecondaryPressed,
    this.icon,
    this.iconColor = AppColors.statusDanger,
    this.iconBackgroundColor = AppColors.statusDangerSoft,
    this.asInlineCard = false,
  });

  final String title;
  final String description;
  final String primaryLabel;
  final VoidCallback onPrimaryPressed;
  final AppButtonVariant primaryVariant;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryPressed;
  final IconData? icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final bool asInlineCard;

  /// Convenience helper to present [AppModalDialog] using [showDialog].
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required String description,
    required String primaryLabel,
    required VoidCallback onPrimaryPressed,
    AppButtonVariant primaryVariant = AppButtonVariant.primary,
    String? secondaryLabel,
    VoidCallback? onSecondaryPressed,
    IconData? icon,
    Color iconColor = AppColors.statusDanger,
    Color iconBackgroundColor = AppColors.statusDangerSoft,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => AppModalDialog(
        title: title,
        description: description,
        primaryLabel: primaryLabel,
        onPrimaryPressed: onPrimaryPressed,
        primaryVariant: primaryVariant,
        secondaryLabel: secondaryLabel,
        onSecondaryPressed: onSecondaryPressed,
        icon: icon,
        iconColor: iconColor,
        iconBackgroundColor: iconBackgroundColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = Container(
      constraints: const BoxConstraints(maxWidth: 326),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.modal),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.modal,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconBackgroundColor,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 24, color: iconColor),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTypography.headingSection,
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTypography.bodyRegular,
          ),
          const SizedBox(height: 16),
          if (secondaryLabel != null)
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: secondaryLabel!,
                    variant: AppButtonVariant.secondary,
                    onPressed: onSecondaryPressed ??
                        () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: AppButton(
                    label: primaryLabel,
                    variant: primaryVariant,
                    onPressed: onPrimaryPressed,
                  ),
                ),
              ],
            )
          else
            AppButton(
              label: primaryLabel,
              variant: primaryVariant,
              onPressed: onPrimaryPressed,
            ),
        ],
      ),
    );

    if (asInlineCard) {
      return card;
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: card,
    );
  }
}
