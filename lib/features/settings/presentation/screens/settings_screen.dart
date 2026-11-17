import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/currency/currency_provider.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../expenses/presentation/widgets/currency_selection_bottom_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final typography = context.typography;
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final currencyState = ref.watch(currencyProvider);
    final currency = currencyState.currency;
    final isAuto = currencyState.isAutoDetected;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(
          'Settings',
          style: typography.headlineMd.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.margin + 2,
          vertical: AppDimens.spaceSm,
        ),
        children: [
          // ---------------------------------------------
          // 1. APPEARANCE
          // ---------------------------------------------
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
                width: 1,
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

                // Segmented Theme Capsule (Dark vs Light)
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
                          onTap: () {
                            if (!isDark) {
                              HapticFeedback.lightImpact();
                              ref
                                  .read(themeModeProvider.notifier)
                                  .setThemeMode(ThemeMode.dark);
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: _ThemeCapsuleButton(
                          label: 'Light',
                          icon: Icons.wb_sunny_outlined,
                          isSelected: !isDark,
                          onTap: () {
                            if (isDark) {
                              HapticFeedback.lightImpact();
                              ref
                                  .read(themeModeProvider.notifier)
                                  .setThemeMode(ThemeMode.light);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ---------------------------------------------
          // 2. CURRENCY & REGION
          // ---------------------------------------------
          Text(
            'Currency & Region',
            style: typography.titleSm.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                CurrencySelectionBottomSheet.show(context);
              },
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceCard,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: colors.borderSubtle.withValues(
                      alpha: colors.isDark ? 0.35 : 0.6,
                    ),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    // Flag Container
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        currency.flag,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Code · Name + Auto Badge
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              '${currency.code} · ${currency.name}',
                              style: typography.titleSm.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.ink,
                                fontSize: 15,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isAuto) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: colors.isDark
                                    ? const Color(0xFF263311)
                                    : colors.primary.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(
                                  AppDimens.radiusFull,
                                ),
                                border: Border.all(
                                  color: colors.isDark
                                      ? const Color(0xFF4C6700)
                                      : colors.primary.withValues(alpha: 0.5),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Auto',
                                style: typography.labelSm.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: colors.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textMuted,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ---------------------------------------------
          // 3. ABOUT EXPENSO
          // ---------------------------------------------
          Text(
            'About Expenso',
            style: typography.titleSm.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                _showAppInfoModal(context);
              },
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceCard,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: colors.borderSubtle.withValues(
                      alpha: colors.isDark ? 0.35 : 0.6,
                    ),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    // Info Icon Container
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.info_outline_rounded,
                        color: colors.primary,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),

                    // App Info & Version
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'App Info',
                            style: typography.titleSm.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Version 1.4.2 & license details',
                            style: typography.labelSm.copyWith(
                              color: colors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textMuted,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimens.spaceXl),
        ],
      ),
    );
  }

  void _showAppInfoModal(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(AppDimens.spaceLg),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppDimens.radiusXl),
            ),
            border: Border(
              top: BorderSide(color: colors.borderSubtle, width: 1),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.borderStrong,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppDimens.spaceMd),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_rounded,
                      color: colors.onPrimary,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Expenso',
                          style: typography.headlineMd.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.ink,
                          ),
                        ),
                        Text(
                          'Version 1.4.2 (Build 100)',
                          style: typography.labelSm.copyWith(
                            color: colors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceLg),
              Container(
                padding: const EdgeInsets.all(AppDimens.spaceMd),
                decoration: BoxDecoration(
                  color: colors.surfaceCard,
                  borderRadius: BorderRadius.circular(AppDimens.radiusLg),
                  border: Border.all(color: colors.borderSubtle, width: 1),
                ),
                child: Column(
                  children: [
                    _ModalInfoRow(
                      icon: Icons.cloud_off_outlined,
                      title: '100% Offline Storage',
                      subtitle: 'All data is stored locally via Hive NoSQL database. No cloud tracking.',
                    ),
                    Divider(color: colors.borderSubtle, height: 24),
                    _ModalInfoRow(
                      icon: Icons.shield_outlined,
                      title: 'Privacy Guaranteed',
                      subtitle: 'Zero analytics, zero tracking, and no external network queries.',
                    ),
                    Divider(color: colors.borderSubtle, height: 24),
                    _ModalInfoRow(
                      icon: Icons.palette_outlined,
                      title: 'Tactile Design',
                      subtitle: 'Custom utility theme powered by Google Plus Jakarta Sans typography.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.spaceLg),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.surfaceCard,
                    foregroundColor: colors.ink,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppDimens.radiusDefault,
                      ),
                      side: BorderSide(color: colors.borderSubtle),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(
                    'Close',
                    style: typography.labelMd.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimens.spaceMd),
            ],
          ),
        );
      },
    );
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

class _ModalInfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ModalInfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: typography.titleSm.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: typography.labelSm.copyWith(
                  color: colors.textMuted,
                  height: 1.3,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
