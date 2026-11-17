import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/period_stats.dart';

class DonutChartWidget extends StatefulWidget {
  final List<CategoryBreakdown> breakdowns;
  final double totalAmount;
  final String periodLabel;
  final String? currencySymbol;

  const DonutChartWidget({
    super.key,
    required this.breakdowns,
    required this.totalAmount,
    required this.periodLabel,
    this.currencySymbol,
  });

  @override
  State<DonutChartWidget> createState() => _DonutChartWidgetState();
}

class _DonutChartWidgetState extends State<DonutChartWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant DonutChartWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.totalAmount != widget.totalAmount ||
        oldWidget.periodLabel != widget.periodLabel) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;

    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                size: const Size(220, 220),
                painter: _DonutChartPainter(
                  breakdowns: widget.breakdowns,
                  animationProgress: _animation.value,
                  trackColor: colors.surfaceContainer,
                  categoryColors: {
                    for (final b in widget.breakdowns)
                      b.category.type: b.category.getEffectiveColor(context),
                  },
                  textColor: colors.ink,
                  cardBgColor: colors.surfaceCard,
                  isDark: colors.isDark,
                ),
              );
            },
          ),
          // Center Text
          widget.totalAmount == 0
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    'Log 1 expense\nto see this fill',
                    textAlign: TextAlign.center,
                    style: typography.labelSm.copyWith(
                      color: colors.textMuted,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'SPENT',
                      style: typography.labelSm.copyWith(
                        letterSpacing: 1.0,
                        color: colors.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      CurrencyFormatter.formatCompact(
                        widget.totalAmount,
                        symbol: widget.currencySymbol,
                      ),
                      style: typography.headlineMd.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.periodLabel,
                      style: typography.labelSm.copyWith(
                        color: colors.primaryDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final List<CategoryBreakdown> breakdowns;
  final double animationProgress;
  final Color trackColor;
  final Map<dynamic, Color> categoryColors;
  final Color textColor;
  final Color cardBgColor;
  final bool isDark;

  _DonutChartPainter({
    required this.breakdowns,
    required this.animationProgress,
    required this.trackColor,
    required this.categoryColors,
    required this.textColor,
    required this.cardBgColor,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    // Thicker, cleaner flat donut ring matching image
    const strokeWidth = 34.0;
    final radius = (size.width - strokeWidth) / 2;

    final activeItems = breakdowns.where((b) => b.percentage > 0).toList();

    // If no data, draw clean subtle track ring
    if (activeItems.isEmpty) {
      final bgPaint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;
      canvas.drawCircle(center, radius, bgPaint);
      return;
    }

    double startAngle = -math.pi / 2; // Start from top (12 o'clock)

    final rect = Rect.fromCircle(center: center, radius: radius);

    // 1. Draw segment arcs (butt cap for flat, clean sector joins)
    for (final item in activeItems) {
      final sweepAngle =
          (item.percentage / 100.0) * (2 * math.pi) * animationProgress;

      if (sweepAngle > 0.001) {
        final arcPaint = Paint()
          ..color = categoryColors[item.category.type] ?? item.category.color
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.butt
          ..strokeWidth = strokeWidth;

        canvas.drawArc(rect, startAngle, sweepAngle, false, arcPaint);
      }
      startAngle += sweepAngle;
    }

    // 2. Draw crisp divider lines between segments (like the image) if multiple segments
    if (activeItems.length > 1 && animationProgress > 0.8) {
      final dividerPaint = Paint()
        ..color = cardBgColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      final innerR = radius - strokeWidth / 2;
      final outerR = radius + strokeWidth / 2;

      double divAngle = -math.pi / 2;
      for (final item in activeItems) {
        final sweepAngle =
            (item.percentage / 100.0) * (2 * math.pi) * animationProgress;

        final p1 = Offset(
          center.dx + innerR * math.cos(divAngle),
          center.dy + innerR * math.sin(divAngle),
        );
        final p2 = Offset(
          center.dx + outerR * math.cos(divAngle),
          center.dy + outerR * math.sin(divAngle),
        );
        canvas.drawLine(p1, p2, dividerPaint);

        divAngle += sweepAngle;
      }
    }

    // 3. Draw percentage labels centered on segments (when segment is large enough >= 6%)
    if (animationProgress > 0.6) {
      double textStartAngle = -math.pi / 2;
      for (final item in activeItems) {
        final sweepAngle =
            (item.percentage / 100.0) * (2 * math.pi) * animationProgress;

        if (item.percentage >= 6.0) {
          final midAngle = textStartAngle + sweepAngle / 2;
          final labelCenter = Offset(
            center.dx + radius * math.cos(midAngle),
            center.dy + radius * math.sin(midAngle),
          );

          final segColor =
              categoryColors[item.category.type] ?? item.category.color;
          final luminance = segColor.computeLuminance();
          // High contrast label color based on segment background brightness
          final segTextColor = luminance > 0.55
              ? const Color(0xFF1E211B)
              : Colors.white;

          final labelText = '${item.percentage.round()}%';
          final textPainter = TextPainter(
            text: TextSpan(
              text: labelText,
              style: TextStyle(
                color: segTextColor.withValues(
                  alpha: ((animationProgress - 0.6) / 0.4).clamp(0.0, 1.0),
                ),
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.2,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();

          textPainter.paint(
            canvas,
            Offset(
              labelCenter.dx - textPainter.width / 2,
              labelCenter.dy - textPainter.height / 2,
            ),
          );
        }
        textStartAngle += sweepAngle;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.animationProgress != animationProgress ||
        oldDelegate.breakdowns != breakdowns ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.categoryColors != categoryColors ||
        oldDelegate.textColor != textColor ||
        oldDelegate.cardBgColor != cardBgColor ||
        oldDelegate.isDark != isDark;
  }
}
