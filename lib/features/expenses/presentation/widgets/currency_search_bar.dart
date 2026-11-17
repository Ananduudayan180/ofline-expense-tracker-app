import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_typography.dart';

class CurrencySearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String query;
  final ValueChanged<String> onQueryChanged;
  final VoidCallback onClear;

  const CurrencySearchBar({
    super.key,
    required this.controller,
    required this.query,
    required this.onQueryChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final typography = context.typography;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.margin),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceMd),
        decoration: BoxDecoration(
          color: colors.surfaceCard,
          borderRadius: BorderRadius.circular(AppDimens.radiusDefault),
          border: Border.all(color: colors.borderSubtle, width: 1),
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, size: 20, color: colors.textMuted),
            const SizedBox(width: AppDimens.spaceSm),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: (value) => onQueryChanged(value.trim()),
                style: typography.bodyMd.copyWith(color: colors.ink),
                decoration: InputDecoration(
                  hintText: 'Search currency, code or country...',
                  hintStyle: typography.bodyMd.copyWith(
                    color: colors.textMuted,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            if (query.isNotEmpty)
              GestureDetector(
                onTap: () {
                  controller.clear();
                  onClear();
                },
                child: Icon(
                  Icons.clear_rounded,
                  size: 18,
                  color: colors.textMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
