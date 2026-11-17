import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';
import '../widgets/app_info_modal.dart';
import '../widgets/currency_section.dart';
import '../widgets/theme_section.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;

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
          const ThemeSection(),
          const SizedBox(height: 24),
          const CurrencySection(),
          const SizedBox(height: 24),
          const _SettingsSectionTitle('About Expenso'),
          const SizedBox(height: 12),
          _AppInfoTile(onTap: () => AppInfoModal.show(context)),
          const SizedBox(height: AppDimens.spaceXl),
        ],
      ),
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String title;
  const _SettingsSectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Text(
      title,
      style: context.typography.titleSm.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: colors.ink,
      ),
    );
  }
}

class _AppInfoTile extends StatelessWidget {
  final VoidCallback onTap;
  const _AppInfoTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: colors.surfaceCard,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: colors.borderSubtle.withValues(
                alpha: colors.isDark ? 0.35 : 0.6,
              ),
            ),
          ),
          child: Row(
            children: [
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
    );
  }
}
