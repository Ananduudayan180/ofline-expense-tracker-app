import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';
import '../../domain/entities/app_currency.dart';
import '../providers/currency_provider.dart';
import 'currency_grid_item.dart';
import 'currency_search_bar.dart';

class CurrencySelectionBottomSheet extends ConsumerStatefulWidget {
  const CurrencySelectionBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CurrencySelectionBottomSheet(),
    );
  }

  @override
  ConsumerState<CurrencySelectionBottomSheet> createState() =>
      _CurrencySelectionBottomSheetState();
}

class _CurrencySelectionBottomSheetState
    extends ConsumerState<CurrencySelectionBottomSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;
    final currencyState = ref.watch(currencyProvider);
    final activeCurrency = currencyState.currency;
    final isAuto = currencyState.isAutoDetected;
    final deviceCurrency = currencyState.deviceCurrency;

    final filteredCurrencies = AppCurrency.supportedCurrencies.where((c) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return c.code.toLowerCase().contains(q) ||
          c.name.toLowerCase().contains(q) ||
          c.country.toLowerCase().contains(q) ||
          c.countryCode.toLowerCase().contains(q) ||
          c.symbol.toLowerCase().contains(q);
    }).toList();

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.8,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimens.radiusXl),
        ),
        border: Border(top: BorderSide(color: colors.borderSubtle, width: 1)),
      ),
      child: Column(
        children: [
          // Drag Handle
          const SizedBox(height: AppDimens.spaceSm),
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

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimens.margin),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Currency & Region',
                      style: typography.headlineMd.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Amounts will be displayed in this currency',
                      style: typography.labelSm.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    Icons.close_rounded,
                    color: colors.textMuted,
                    size: 22,
                  ),
                  splashRadius: 20,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimens.spaceMd),

          // Search Field
          CurrencySearchBar(
            controller: _searchController,
            query: _searchQuery,
            onQueryChanged: (query) => setState(() => _searchQuery = query),
            onClear: () => setState(() => _searchQuery = ''),
          ),
          const SizedBox(height: AppDimens.spaceMd),

          // List of options
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.margin,
                vertical: AppDimens.spaceSm,
              ),
              children: [
                // Option A: Auto-Detect from Device
                if (_searchQuery.isEmpty) ...[
                  _AutoDetectTile(
                    deviceCurrency: deviceCurrency,
                    isSelected: isAuto,
                    onTap: () async {
                      HapticFeedback.lightImpact();
                      await ref
                          .read(currencyProvider.notifier)
                          .enableAutoDetect();
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: colors.surfaceCard,
                            content: Text(
                              'Auto-detected currency: ${deviceCurrency.flag} ${deviceCurrency.symbol} (${deviceCurrency.name})',
                              style: typography.bodyMd.copyWith(
                                color: colors.ink,
                              ),
                            ),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(color: colors.borderSubtle),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: AppDimens.spaceMd),
                  Text(
                    'ALL CURRENCIES',
                    style: typography.labelSm.copyWith(
                      color: colors.textMuted,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceSm),
                ],

                // Currency rows
                for (final curr in filteredCurrencies) ...[
                  CurrencyGridItem(
                    currency: curr,
                    isSelected: !isAuto && activeCurrency.code == curr.code,
                    onTap: () async {
                      HapticFeedback.lightImpact();
                      await ref
                          .read(currencyProvider.notifier)
                          .selectCurrency(curr);
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: colors.surfaceCard,
                            content: Text(
                              'Currency set to ${curr.flag} ${curr.symbol} (${curr.name})',
                              style: typography.bodyMd.copyWith(
                                color: colors.ink,
                              ),
                            ),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(color: colors.borderSubtle),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: AppDimens.spaceSm),
                ],
                const SizedBox(height: AppDimens.spaceXl),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AutoDetectTile extends StatelessWidget {
  final AppCurrency deviceCurrency;
  final bool isSelected;
  final VoidCallback onTap;

  const _AutoDetectTile({
    required this.deviceCurrency,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        child: Container(
          padding: const EdgeInsets.all(AppDimens.spaceMd),
          decoration: BoxDecoration(
            color: isSelected
                ? colors.primary.withValues(alpha: colors.isDark ? 0.15 : 0.2)
                : colors.surfaceCard,
            borderRadius: BorderRadius.circular(AppDimens.radiusLg),
            border: Border.all(
              color: isSelected ? colors.primary : colors.borderSubtle,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? colors.primary
                      : colors.surfaceContainerLow,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: isSelected ? colors.onPrimary : colors.ink,
                  size: 22,
                ),
              ),
              const SizedBox(width: AppDimens.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Device Region (Auto)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: typography.titleSm.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.ink,
                            ),
                          ),
                        ),
                        if (isSelected) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'ACTIVE',
                              style: typography.labelSm.copyWith(
                                color: colors.onPrimary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Matched ${deviceCurrency.country} • ${deviceCurrency.flag} ${deviceCurrency.symbol} (${deviceCurrency.code})',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: typography.labelSm.copyWith(
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle_rounded,
                  color: colors.isDark ? colors.primaryDark : colors.primary,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
