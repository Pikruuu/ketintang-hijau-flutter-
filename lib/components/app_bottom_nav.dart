import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Data model for a tab inside [AppBottomNav].
class AppBottomNavItem {
  const AppBottomNavItem({
    required this.label,
    required this.icon,
    this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData? activeIcon;
}

/// Persistent 4-tab bottom navigation bar shared across all 4 main pages.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = defaultItems,
  });

  static const List<AppBottomNavItem> defaultItems = [
    AppBottomNavItem(
      label: 'Dashboard',
      icon: Icons.grid_view_rounded,
    ),
    AppBottomNavItem(
      label: 'Grafik',
      icon: Icons.show_chart_rounded,
    ),
    AppBottomNavItem(
      label: 'Kontrol',
      icon: Icons.tune_rounded,
    ),
    AppBottomNavItem(
      label: 'Profil',
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
    ),
  ];

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppBottomNavItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgSurface,
        border: Border(
          top: BorderSide(color: AppColors.borderSubtle, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: 72,
          padding: const EdgeInsets.fromLTRB(24, 10, 24, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isActive = index == currentIndex;
              return GestureDetector(
                onTap: () => onTap(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 68,
                  height: 48,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.brandSoft : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isActive ? (item.activeIcon ?? item.icon) : item.icon,
                        size: 20,
                        color: isActive
                            ? AppColors.brandPrimary
                            : AppColors.textMuted,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: isActive
                            ? AppTypography.labelSmall
                                .copyWith(color: AppColors.brandPrimary)
                            : AppTypography.captionMicro
                                .copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
