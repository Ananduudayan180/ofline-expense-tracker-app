import 'package:flutter/material.dart';

import '../../../../core/constants/app_typography.dart';

class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: context.typography.titleMd);
  }
}
