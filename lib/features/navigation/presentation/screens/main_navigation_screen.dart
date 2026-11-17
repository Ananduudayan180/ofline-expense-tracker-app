import 'package:flutter/material.dart';

import 'package:expense_tracker/core/constants/app_colors.dart';
import 'package:expense_tracker/features/settings/presentation/screens/settings_screen.dart';

import '../widgets/custom_bottom_nav_bar.dart';

import 'package:expense_tracker/features/expenses/presentation/screens/home_screen.dart';
import 'package:expense_tracker/features/statistics/presentation/screens/statistics_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    StatisticsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTabSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
