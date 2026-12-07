import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'app_tokens.dart';
import 'status_badge.dart';

/// Dual-series smooth line trend chart card used on Analisis Pertumbuhan.
class TrendChartCard extends StatelessWidget {
  const TrendChartCard({
    super.key,
    required this.subtitle,
    required this.headlineValue,
    required this.badgeLabel,
    this.badgeTone = StatusBadgeTone.success,
    required this.primarySeries,
    required this.secondarySeries,
    required this.xAxisLabels,
    this.activeXIndex = 3,
    this.highlightPointIndex,
    this.primaryColor = AppColors.brandPrimary,
    this.secondaryColor = AppColors.statusInfo,
    this.chartHeight = 126,
    this.onXAxisTap,
  });

  final String subtitle;
  final String headlineValue;
  final String badgeLabel;
  final StatusBadgeTone badgeTone;

  /// Normalized or raw numeric values for the top (green) line.
  final List<double> primarySeries;

  /// Normalized or raw numeric values for the lower (blue) line.
  final List<double> secondarySeries;

  /// Labels shown along the X-axis (e.g. ['06:00', '12:00', '18:00', '00:00']).
  final List<String> xAxisLabels;
  final int activeXIndex;
  final int? highlightPointIndex;
  final Color primaryColor;
  final Color secondaryColor;
  final double chartHeight;
  final ValueChanged<int>? onXAxisTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.captionMicro
                          .copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      headlineValue,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.kpiLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(label: badgeLabel, tone: badgeTone),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: chartHeight,
            child: CustomPaint(
              painter: _DualLineChartPainter(
                primarySeries: primarySeries,
                secondarySeries: secondarySeries,
                primaryColor: primaryColor,
                secondaryColor: secondaryColor,
                highlightIndex: highlightPointIndex,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(xAxisLabels.length, (index) {
              final isActive = index == activeXIndex;
              return GestureDetector(
                onTap: onXAxisTap != null ? () => onXAxisTap!(index) : null,
                behavior: HitTestBehavior.opaque,
                child: isActive
                    ? Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.brandPrimary,
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Text(
                          xAxisLabels[index],
                          style: AppTypography.captionMicro
                              .copyWith(color: AppColors.textOnDark),
                        ),
                      )
                    : Text(
                        xAxisLabels[index],
                        style: AppTypography.captionMicro,
                      ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _DualLineChartPainter extends CustomPainter {
  _DualLineChartPainter({
    required this.primarySeries,
    required this.secondarySeries,
    required this.primaryColor,
    required this.secondaryColor,
    this.highlightIndex,
  });

  final List<double> primarySeries;
  final List<double> secondarySeries;
  final Color primaryColor;
  final Color secondaryColor;
  final int? highlightIndex;

  @override
  void paint(Canvas canvas, Size size) {
    // Draw 3 horizontal dashed grid lines
    final gridPaint = Paint()
      ..color = AppColors.borderSubtle
      ..strokeWidth = 1;

    for (final fraction in [0.19, 0.51, 0.83]) {
      final y = size.height * fraction;
      const dashWidth = 4.0;
      const dashSpace = 4.0;
      double startX = 0;
      while (startX < size.width) {
        canvas.drawLine(
          Offset(startX, y),
          Offset(math.min(startX + dashWidth, size.width), y),
          gridPaint,
        );
        startX += dashWidth + dashSpace;
      }
    }

    final allValues = [...primarySeries, ...secondarySeries];
    if (allValues.isEmpty) return;

    final minVal = allValues.reduce(math.min);
    final maxVal = allValues.reduce(math.max);
    final range = (maxVal - minVal).abs() < 0.001 ? 1.0 : (maxVal - minVal);

    List<Offset> toPoints(List<double> series) {
      if (series.isEmpty) return const [];
      if (series.length == 1) {
        return [Offset(size.width / 2, size.height * 0.5)];
      }
      final topPad = size.height * 0.16;
      final bottomPad = size.height * 0.22;
      final usableH = size.height - topPad - bottomPad;
      return List.generate(series.length, (i) {
        final x = size.width * (i / (series.length - 1));
        final norm = (series[i] - minVal) / range;
        final y = topPad + usableH * (1 - norm);
        return Offset(x, y);
      });
    }

    Path buildSmoothPath(List<Offset> pts) {
      final path = Path();
      if (pts.isEmpty) return path;
      path.moveTo(pts.first.dx, pts.first.dy);
      for (int i = 0; i < pts.length - 1; i++) {
        final p0 = pts[i];
        final p1 = pts[i + 1];
        final cpX = (p0.dx + p1.dx) / 2;
        path.cubicTo(cpX, p0.dy, cpX, p1.dy, p1.dx, p1.dy);
      }
      return path;
    }

    final primaryPts = toPoints(primarySeries);
    final secondaryPts = toPoints(secondarySeries);

    if (primaryPts.length >= 2) {
      final linePath = buildSmoothPath(primaryPts);
      final areaPath = Path.from(linePath)
        ..lineTo(primaryPts.last.dx, size.height * 0.95)
        ..lineTo(primaryPts.first.dx, size.height * 0.95)
        ..close();

      final areaPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            primaryColor.withValues(alpha: 0.18),
            primaryColor.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      canvas.drawPath(areaPath, areaPaint);

      final primaryPaint = Paint()
        ..color = primaryColor
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(linePath, primaryPaint);
    }

    if (secondaryPts.length >= 2) {
      final secondaryPath = buildSmoothPath(secondaryPts);
      final secondaryPaint = Paint()
        ..color = secondaryColor
        ..strokeWidth = 2.2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(secondaryPath, secondaryPaint);
    }

    // Highlight dots
    if (primaryPts.isNotEmpty) {
      final idx = (highlightIndex ?? (primaryPts.length - 2))
          .clamp(0, primaryPts.length - 1);
      final pt = primaryPts[idx];
      canvas.drawCircle(pt, 5, Paint()..color = primaryColor);
      canvas.drawCircle(
        pt,
        5,
        Paint()
          ..color = AppColors.bgSurface
          ..strokeWidth = 2
          ..style = PaintingStyle.stroke,
      );
    }

    if (secondaryPts.isNotEmpty) {
      final idx = (highlightIndex ?? (secondaryPts.length - 2))
          .clamp(0, secondaryPts.length - 1);
      final pt = secondaryPts[idx];
      canvas.drawCircle(pt, 4.5, Paint()..color = AppColors.bgSurface);
      canvas.drawCircle(
        pt,
        4.5,
        Paint()
          ..color = secondaryColor
          ..strokeWidth = 2.2
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DualLineChartPainter oldDelegate) {
    return oldDelegate.primarySeries != primarySeries ||
        oldDelegate.secondarySeries != secondarySeries ||
        oldDelegate.highlightIndex != highlightIndex ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor;
  }
}

/// Data model for a single bar inside [DailyVolumeCard].
class VolumeBarData {
  const VolumeBarData({
    required this.dayLabel,
    required this.value,
    required this.valueLabel,
    this.isHighlighted = false,
  });

  final String dayLabel;
  final double value;
  final String valueLabel;
  final bool isHighlighted;
}

/// Vertical bar chart card used for "Volume Penyiraman Harian".
class DailyVolumeCard extends StatelessWidget {
  const DailyVolumeCard({
    super.key,
    required this.title,
    required this.badgeLabel,
    this.badgeTone = StatusBadgeTone.info,
    required this.bars,
    this.maxBarHeight = 80,
    this.onBarTap,
  });

  final String title;
  final String badgeLabel;
  final StatusBadgeTone badgeTone;
  final List<VolumeBarData> bars;
  final double maxBarHeight;
  final ValueChanged<int>? onBarTap;

  @override
  Widget build(BuildContext context) {
    final maxValue = bars.isEmpty
        ? 1.0
        : bars.map((b) => b.value).reduce(math.max).clamp(1.0, double.infinity);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.bgSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
              StatusBadge(label: badgeLabel, tone: badgeTone),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(bars.length, (index) {
              final bar = bars[index];
              final barHeight =
                  ((bar.value / maxValue) * maxBarHeight).clamp(12.0, maxBarHeight);
              return GestureDetector(
                onTap: onBarTap != null ? () => onBarTap!(index) : null,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      bar.valueLabel,
                      style: AppTypography.captionMicro.copyWith(
                        color: bar.isHighlighted
                            ? AppColors.brandPrimary
                            : AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 28,
                      height: barHeight,
                      decoration: BoxDecoration(
                        color: bar.isHighlighted
                            ? AppColors.brandPrimary
                            : AppColors.brandSoft,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      bar.dayLabel,
                      style: bar.isHighlighted
                          ? AppTypography.labelSmall
                          : AppTypography.captionMicro,
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
