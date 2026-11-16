import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:expense_tracker/main.dart';
import 'package:expense_tracker/core/theme/theme_provider.dart';
import 'package:expense_tracker/features/expenses/presentation/widgets/theme_toggle_button.dart';

void main() {
  group('Theme Mode Notifier Tests', () {
    test('Initial theme mode defaults to light', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final themeMode = container.read(themeModeProvider);
      expect(themeMode, ThemeMode.light);
    });

    test('Toggle theme switches between light and dark', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), ThemeMode.light);

      await container.read(themeModeProvider.notifier).toggleTheme();
      expect(container.read(themeModeProvider), ThemeMode.dark);

      await container.read(themeModeProvider.notifier).toggleTheme();
      expect(container.read(themeModeProvider), ThemeMode.light);
    });
  });

  group('Settings Screen Theme Tests', () {
    testWidgets('Switches to Settings tab and changes theme mode', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: ExpenseTrackerApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Tap on Settings tab in the custom bottom nav bar
      final settingsTab = find.text('Settings');
      expect(settingsTab, findsOneWidget);
      await tester.tap(settingsTab);
      await tester.pumpAndSettle();

      // Find Dark button and tap it
      final darkTab = find.text('Dark');
      expect(darkTab, findsOneWidget);
      await tester.tap(darkTab);
      await tester.pumpAndSettle();

      // Find Light button and tap it back
      final lightTab = find.text('Light');
      expect(lightTab, findsOneWidget);
      await tester.tap(lightTab);
      await tester.pumpAndSettle();
    });

    testWidgets('ThemeToggleButton standalone widget functions correctly', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: ThemeToggleButton(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final toggleButtonFinder = find.byType(ThemeToggleButton);
      expect(toggleButtonFinder, findsOneWidget);
      expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);

      await tester.tap(toggleButtonFinder);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
    });
  });
}
