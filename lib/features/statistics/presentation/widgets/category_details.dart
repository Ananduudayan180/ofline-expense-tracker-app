import 'package:expense_tracker/core/constants/app_colors.dart';
import 'package:expense_tracker/core/constants/app_dimens.dart';
import 'package:expense_tracker/core/constants/app_typography.dart';
import 'package:expense_tracker/features/settings/presentation/providers/currency_provider.dart';
import 'package:expense_tracker/core/utils/currency_formatter.dart';
import 'package:expense_tracker/features/statistics/presentation/providers/stats_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryDetails extends ConsumerWidget {
  const CategoryDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final typography = context.typography;
    final stats = ref.watch(periodStatsProvider);
    final currency = ref.watch(currencyProvider).currency;

    // Filter to only active categories (amount > 0)
    final activeItems = stats.categoryBreakdowns
        .where((b) => b.amount > 0)
        .toList();

    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceLg),
      decoration: BoxDecoration(
        color: colors.surfaceCard,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        border: Border.all(color: colors.borderSubtle, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Category Details',
                style: typography.titleSm.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
              Text(
                activeItems.isEmpty
                    ? '0 Categories'
                    : '${activeItems.length} Categories',
                style: typography.labelSm.copyWith(color: colors.textMuted),
              ),
            ],
          ),
          const SizedBox(height: AppDimens.spaceMd),

          if (activeItems.isEmpty) ...[
            // Consistent empty state matching Home screen's design language
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: AppDimens.spaceLg,
                horizontal: AppDimens.spaceMd,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.wallet_outlined,
                    size: 44,
                    color: colors.textMuted,
                  ),
                  const SizedBox(height: AppDimens.spaceSm),
                  Text(
                    'No expenses recorded yet',
                    style: typography.titleSm.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Log an expense to see breakdown details',
                    style: typography.bodyMd.copyWith(
                      color: colors.textMuted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            // Only render categories with spending
            for (final item in activeItems) ...[
              Container(
                margin: const EdgeInsets.only(bottom: AppDimens.spaceSm),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    // Dot
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: item.category.getEffectiveColor(context),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Icon tile
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: colors.surfaceCard,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        item.category.icon,
                        size: 18,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(width: AppDimens.spaceSm),
                    // Label & Count
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.category.fullName,
                            style: typography.titleSm.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                          ),
                          Text(
                            '${item.count} transaction${item.count == 1 ? '' : 's'}',
                            style: typography.labelSm.copyWith(
                              color: colors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Amount & %
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          CurrencyFormatter.format(
                            item.amount,
                            symbol: currency.symbol,
                          ),
                          style: typography.titleSm.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: colors.ink,
                          ),
                        ),
                        Text(
                          '${item.percentage.toStringAsFixed(0)}%',
                          style: typography.labelSm.copyWith(
                            color: colors.primaryDark,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
