import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/widgets/app_card.dart';
import '../providers/currency_provider.dart';
import 'currency_selection_bottom_sheet.dart';
import 'settings_section_header.dart';

class CurrencySection extends ConsumerWidget {
  const CurrencySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final typography = context.typography;
    final currencyState = ref.watch(currencyProvider);
    final currency = currencyState.currency;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SettingsSectionHeader('Currency & Region'),
        const SizedBox(height: 12),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              CurrencySelectionBottomSheet.show(context);
            },
            borderRadius: BorderRadius.circular(22),
            child: AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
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
                    child: Text(
                      currency.flag,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            '${currency.code} · ${currency.name}',
                            style: typography.titleSm.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (currencyState.isAutoDetected) ...[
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
                              ),
                            ),
                            child: Text(
                              'Auto',
                              style: typography.labelSm.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.isDark
                                    ? colors.primary
                                    : colors.primaryDark,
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
      ],
    );
  }
}
