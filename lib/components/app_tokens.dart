import 'package:flutter/material.dart';

/// Semantic color tokens from the AgroPulse Design System.
class AppColors {
  const AppColors._();

  // Backgrounds & Surfaces
  static const Color bgCanvas = Color(0xFFECF3EE);
  static const Color bgSurface = Color(0xFFFFFFFF);
  static const Color bgSurfaceSubtle = Color(0xFFEBF1ED);
  static const Color bgSurfaceDark = Color(0xFF0D261C);

  // Borders
  static const Color borderSubtle = Color(0xFFDCE6E0);

  // Brand
  static const Color brandPrimary = Color(0xFF0E6B47);
  static const Color brandSoft = Color(0xFFDCF2E6);

  // Status
  static const Color statusSuccess = Color(0xFF16A34A);
  static const Color statusSuccessSoft = Color(0xFFDCFCE7);
  static const Color statusInfo = Color(0xFF0284C7);
  static const Color statusInfoSoft = Color(0xFFE0F2FE);
  static const Color statusWarning = Color(0xFFD97706);
  static const Color statusWarningSoft = Color(0xFFFEF3C7);
  static const Color statusDanger = Color(0xFFDC2626);
  static const Color statusDangerSoft = Color(0xFFFEE2E2);

  // Text
  static const Color textPrimary = Color(0xFF0F1F17);
  static const Color textSecondary = Color(0xFF4E6358);
  static const Color textMuted = Color(0xFF7C8F85);
  static const Color textOnDark = Color(0xFFFFFFFF);

  // Gradients
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [brandPrimary, statusSuccess],
  );
}

/// Border radius tokens.
class AppRadius {
  const AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 18;
  static const double modal = 20;
  static const double full = 999;
}

/// Spacing scale tokens.
class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
}

/// Elevation shadow tokens.
class AppShadows {
  const AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0D0F1F17),
      offset: Offset(0, 2),
      blurRadius: 10,
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x290D1A14),
      offset: Offset(0, 12),
      blurRadius: 32,
      spreadRadius: 0,
    ),
  ];
}

/// Typography scale based on Plus Jakarta Sans.
class AppTypography {
  const AppTypography._();

  static const String fontFamily = 'Plus Jakarta Sans';

  static const TextStyle displayPageTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    letterSpacing: -0.48,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingSection = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
    letterSpacing: -0.16,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingCardTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle kpiLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    fontWeight: FontWeight.w800,
    height: 32 / 26,
    letterSpacing: -0.52,
    color: AppColors.textPrimary,
  );

  static const TextStyle kpiMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 26 / 20,
    letterSpacing: -0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyRegular = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 18 / 13,
    letterSpacing: 0,
    color: AppColors.textSecondary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 18 / 13,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w600,
    height: 14 / 11,
    letterSpacing: 0.22,
    color: AppColors.textPrimary,
  );

  static const TextStyle captionMicro = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: 14 / 10,
    letterSpacing: 0,
    color: AppColors.textMuted,
  );
}
