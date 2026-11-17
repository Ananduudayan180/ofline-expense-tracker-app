import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';

class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader(this.title, {super.key});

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
