import 'package:flutter/material.dart';
import 'app_tokens.dart';
import 'app_toggle_switch.dart';
import 'status_badge.dart';

/// Profile summary card with avatar, name, role, and verification badge.
class ProfileHeroCard extends StatelessWidget {
  const ProfileHeroCard({
    super.key,
    required this.name,
    required this.role,
    this.badgeLabel = 'Terverifikasi',
    this.badgeTone = StatusBadgeTone.success,
    this.avatarImage,
    this.avatarAsset = 'assets/images/avatar_agronomist.png',
    this.onTap,
  });

  final String name;
  final String role;
  final String badgeLabel;
  final StatusBadgeTone badgeTone;
  final ImageProvider? avatarImage;
  final String? avatarAsset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ImageProvider? resolvedAvatar =
        avatarImage ?? (avatarAsset != null ? AssetImage(avatarAsset!) : null);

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
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.brandPrimary,
                      width: 2.5,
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
                          size: 28,
                          color: AppColors.brandPrimary,
                        )
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.headingSection,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        role,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyRegular,
                      ),
                      const SizedBox(height: 6),
                      StatusBadge(label: badgeLabel, tone: badgeTone),
                    ],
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

/// Grouped settings container card with automatic subtle dividers.
class SettingsGroupCard extends StatelessWidget {
  const SettingsGroupCard({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.borderSubtle,
              ),
          ],
        ],
      ),
    );
  }
}

/// Single row inside [SettingsGroupCard] with named constructors for common variants.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.label,
    required this.trailing,
    this.onTap,
  });

  /// Navigation / value picker row (e.g. "Mode Tampilan" -> "Terang >").
  factory SettingsRow.navigation({
    Key? key,
    required String label,
    required String valueText,
    VoidCallback? onTap,
  }) {
    return SettingsRow(
      key: key,
      label: label,
      onTap: onTap,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            valueText,
            style: AppTypography.labelSmall
                .copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.chevron_right_rounded,
            size: 16,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }

  /// Binary toggle row (e.g. "Notifikasi Sensor" -> [AppToggleSwitch]).
  factory SettingsRow.toggle({
    Key? key,
    required String label,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    return SettingsRow(
      key: key,
      label: label,
      onTap: onChanged != null ? () => onChanged(!value) : null,
      trailing: AppToggleSwitch(value: value, onChanged: onChanged),
    );
  }

  /// Status badge row (e.g. "Sinkronisasi IoT" -> [StatusBadge]).
  factory SettingsRow.badge({
    Key? key,
    required String label,
    required String badgeLabel,
    StatusBadgeTone badgeTone = StatusBadgeTone.success,
    VoidCallback? onTap,
  }) {
    return SettingsRow(
      key: key,
      label: label,
      onTap: onTap,
      trailing: StatusBadge(label: badgeLabel, tone: badgeTone),
    );
  }

  final String label;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodyMedium,
              ),
            ),
            const SizedBox(width: 12),
            trailing,
          ],
        ),
      ),
    );
  }
}
