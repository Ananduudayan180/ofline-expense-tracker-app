import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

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
                            'Version: 1.1.0+2',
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
    const privacyPolicyUrl = 'https://sites.google.com/view/expenso-app-policy';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: EdgeInsets.only(
            left: AppDimens.margin,
            right: AppDimens.margin,
            top: AppDimens.spaceMd,
            bottom: MediaQuery.paddingOf(ctx).bottom + AppDimens.spaceLg,
          ),
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppDimens.radiusXl),
            ),
            border: Border(
              top: BorderSide(
                color: colors.borderSubtle.withValues(
                  alpha: colors.isDark ? 0.35 : 0.6,
                ),
                width: 1,
              ),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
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
              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'App Info',
                    style: typography.headlineMd.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.ink,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: colors.textMuted,
                      size: 22,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceSm),
              // Info card
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimens.spaceMd,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: colors.borderSubtle.withValues(
                      alpha: colors.isDark ? 0.35 : 0.6,
                    ),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    // App Name
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'App Name',
                            style: typography.titleSm.copyWith(
                              color: colors.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Expenso',
                            style: typography.titleSm.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      color: colors.borderSubtle.withValues(
                        alpha: colors.isDark ? 0.3 : 0.6,
                      ),
                      height: 1,
                    ),
                    // App Version
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'App Version',
                            style: typography.titleSm.copyWith(
                              color: colors.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: colors.surfaceContainerLow,
                              borderRadius: BorderRadius.circular(
                                AppDimens.radiusFull,
                              ),
                              border: Border.all(
                                color: colors.borderSubtle,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              '1.1.0+2',
                              style: typography.labelMd.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      color: colors.borderSubtle.withValues(
                        alpha: colors.isDark ? 0.3 : 0.6,
                      ),
                      height: 1,
                    ),
                    // Privacy Policy
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Privacy Policy',
                            style: typography.titleSm.copyWith(
                              color: colors.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              _openPrivacyPolicy(ctx, privacyPolicyUrl);
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      privacyPolicyUrl,
                                      style: typography.bodyMd.copyWith(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w600,
                                        decoration: TextDecoration.underline,
                                        decorationColor: colors.primary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.open_in_new_rounded,
                                    size: 18,
                                    color: colors.primary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimens.spaceMd),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openPrivacyPolicy(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        return;
      }
    } catch (_) {}
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Link copied to clipboard!'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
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
