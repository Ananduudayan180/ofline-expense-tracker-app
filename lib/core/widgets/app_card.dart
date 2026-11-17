import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Shared surface card styling for app sections and content panels.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.borderRadius = 22,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: colors.surfaceCard,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: colors.borderSubtle.withValues(
            alpha: colors.isDark ? 0.35 : 0.6,
          ),
        ),
      ),
      child: child,
    );
  }
}
