import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/theme/theme_provider.dart';

class ThemeSection extends ConsumerWidget {
  const ThemeSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final typography = context.typography;
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Appearance',
          style: typography.titleSm.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: colors.ink,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: colors.surfaceCard,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: colors.borderSubtle.withValues(
                alpha: colors.isDark ? 0.35 : 0.6,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Theme Mode',
                style: typography.labelMd.copyWith(
                  color: colors.textMuted,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: colors.isDark
                      ? const Color(0xFF131510)
                      : colors.surfaceContainer,
                  borderRadius: BorderRadius.circular(AppDimens.radiusFull),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _ThemeCapsuleButton(
                        label: 'Dark',
                        icon: Icons.nightlight_round,
                        isSelected: isDark,
                        onTap: () => _setTheme(ref, isDark, ThemeMode.dark),
                      ),
                    ),
                    Expanded(
                      child: _ThemeCapsuleButton(
                        label: 'Light',
                        icon: Icons.wb_sunny_outlined,
                        isSelected: !isDark,
                        onTap: () => _setTheme(ref, !isDark, ThemeMode.light),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _setTheme(WidgetRef ref, bool alreadySelected, ThemeMode mode) {
    if (alreadySelected) return;
    HapticFeedback.lightImpact();
    ref.read(themeModeProvider.notifier).setThemeMode(mode);
  }
}

class _ThemeCapsuleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeCapsuleButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimens.radiusFull),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? colors.onPrimary : colors.textMuted,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: typography.labelMd.copyWith(
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? colors.onPrimary : colors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
