import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Reusable 36x36 bordered icon button (used for Back, Notif, Export CSV, Refresh).
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 36,
    this.iconSize = 18,
    this.iconColor = AppColors.textPrimary,
    this.borderRadius = AppRadius.full,
    this.showIndicator = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;
  final Color iconColor;
  final double borderRadius;
  final bool showIndicator;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: const BorderSide(color: AppColors.borderSubtle, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: iconSize, color: iconColor),
              if (showIndicator)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.statusDanger,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Brand header bar used on the Dashboard page.
class AppBrandTopBar extends StatelessWidget {
  const AppBrandTopBar({
    super.key,
    this.brandName = 'AgroPulse',
    required this.subtitle,
    this.brandIcon = Icons.eco_outlined,
    this.onNotificationTap,
    this.hasUnreadNotification = false,
    this.avatarImage,
    this.avatarAsset = 'assets/images/avatar_agronomist.png',
    this.onAvatarTap,
  });

  final String brandName;
  final String subtitle;
  final IconData brandIcon;
  final VoidCallback? onNotificationTap;
  final bool hasUnreadNotification;
  final ImageProvider? avatarImage;
  final String? avatarAsset;
  final VoidCallback? onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final ImageProvider? resolvedAvatar =
        avatarImage ?? (avatarAsset != null ? AssetImage(avatarAsset!) : null);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: AppColors.brandPrimary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(brandIcon, size: 18, color: AppColors.textOnDark),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      brandName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headingCardTitle,
                    ),
                    const SizedBox(height: 1),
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
            ],
          ),
        ),
        const SizedBox(width: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIconButton(
              icon: Icons.notifications_none_rounded,
              onTap: onNotificationTap,
              showIndicator: hasUnreadNotification,
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onAvatarTap,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.brandPrimary,
                    width: 1.5,
                  ),
                  color: AppColors.brandSoft,
                  image: resolvedAvatar != null
                      ? DecorationImage(
                          image: resolvedAvatar,
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: resolvedAvatar == null
                    ? const Icon(
                        Icons.person_rounded,
                        size: 18,
                        color: AppColors.brandPrimary,
                      )
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Centered page header bar with optional back button and trailing widget
/// (used on Analisis Pertumbuhan & Kontrol Irigasi).
class AppPageTopBar extends StatelessWidget {
  const AppPageTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (onBack != null)
          AppIconButton(
            icon: Icons.arrow_back_rounded,
            onTap: onBack,
          )
        else
          const SizedBox(width: 36, height: 36),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.headingSection,
            ),
          ),
        ),
        trailing ?? const SizedBox(width: 36, height: 36),
      ],
    );
  }
}

/// Large display title header bar with optional trailing action
/// (used on Profil Agronomis).
class AppTitleTopBar extends StatelessWidget {
  const AppTitleTopBar({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final Widget? trailing;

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
            style: AppTypography.displayPageTitle,
          ),
        ),
        ?trailing,
      ],
    );
  }
}
