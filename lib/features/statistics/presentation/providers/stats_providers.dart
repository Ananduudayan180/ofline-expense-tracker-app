import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/domain/entities/expense_category.dart';
import 'package:expense_tracker/features/expenses/domain/entities/period_stats.dart';
import 'package:expense_tracker/features/expenses/presentation/providers/expense_list_providers.dart';

// Selected Stats Period Notifier (Daily, Weekly, Monthly)
class SelectedStatsPeriodNotifier extends Notifier<StatsPeriod> {
  @override
  StatsPeriod build() => StatsPeriod.monthly;

  void setPeriod(StatsPeriod period) {
    state = period;
  }
}

final selectedStatsPeriodProvider =
    NotifierProvider<SelectedStatsPeriodNotifier, StatsPeriod>(
      SelectedStatsPeriodNotifier.new,
    );

// Monthly Total Provider
final currentMonthStatsProvider = Provider<PeriodStats>((ref) {
  final expensesAsync = ref.watch(expenseListProvider);
  final expenses = expensesAsync.value ?? [];
  return _calculateStats(expenses, StatsPeriod.monthly);
});

// Today Spending Provider
final todayStatsProvider = Provider<({double total, int count})>((ref) {
  final expensesAsync = ref.watch(expenseListProvider);
  final expenses = expensesAsync.value ?? [];
  final now = DateTime.now();

  final todayExpenses = expenses.where((e) {
    return e.dateTime.year == now.year &&
        e.dateTime.month == now.month &&
        e.dateTime.day == now.day;
  }).toList();

  final total = todayExpenses.fold<double>(0.0, (sum, e) => sum + e.amount);
  return (total: total, count: todayExpenses.length);
});

// Filtered Period Stats Provider for the Statistics Screen
final periodStatsProvider = Provider<PeriodStats>((ref) {
  final period = ref.watch(selectedStatsPeriodProvider);
  final expensesAsync = ref.watch(expenseListProvider);
  final expenses = expensesAsync.value ?? [];
  return _calculateStats(expenses, period);
});

PeriodStats _calculateStats(List<Expense> expenses, StatsPeriod period) {
  final now = DateTime.now();
  List<Expense> filtered = [];
  List<Expense> previousFiltered = [];

  switch (period) {
    case StatsPeriod.daily:
      final todayStart = DateTime(now.year, now.month, now.day);
      final yesterdayStart = DateTime(now.year, now.month, now.day - 1);

      filtered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(todayStart);
      }).toList();
      previousFiltered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(yesterdayStart) && dt.isBefore(todayStart);
      }).toList();
      break;

    case StatsPeriod.weekly:
      final todayMidnight = DateTime(now.year, now.month, now.day);
      final weekStart = todayMidnight.subtract(Duration(days: now.weekday - 1));
      final prevWeekStart = weekStart.subtract(const Duration(days: 7));

      filtered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(weekStart);
      }).toList();
      previousFiltered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(prevWeekStart) && dt.isBefore(weekStart);
      }).toList();
      break;

    case StatsPeriod.monthly:
      final monthStart = DateTime(now.year, now.month, 1);
      final prevMonthStart = DateTime(now.year, now.month - 1, 1);

      filtered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(monthStart);
      }).toList();
      previousFiltered = expenses.where((e) {
        final dt = e.dateTime.toLocal();
        return !dt.isBefore(prevMonthStart) && dt.isBefore(monthStart);
      }).toList();
      break;
  }

  final total = filtered.fold<double>(0.0, (sum, e) => sum + e.amount);
  final previousTotal = previousFiltered.fold<double>(
    0.0,
    (sum, e) => sum + e.amount,
  );

  // Group by category
  final Map<ExpenseCategoryType, ({double amount, int count})> categoryMap = {};
  for (final cat in ExpenseCategory.all) {
    categoryMap[cat.type] = (amount: 0.0, count: 0);
  }

  for (final e in filtered) {
    final current = categoryMap[e.category.type]!;
    categoryMap[e.category.type] = (
      amount: current.amount + e.amount,
      count: current.count + 1,
    );
  }

  final breakdowns = <CategoryBreakdown>[];
  for (final cat in ExpenseCategory.all) {
    final data = categoryMap[cat.type]!;
    final percentage = total > 0 ? (data.amount / total) * 100 : 0.0;
    breakdowns.add(
      CategoryBreakdown(
        category: cat,
        amount: data.amount,
        count: data.count,
        percentage: percentage,
      ),
    );
  }

  // Sort descending by amount
  breakdowns.sort((a, b) => b.amount.compareTo(a.amount));

  final topCategory = breakdowns.isNotEmpty && breakdowns.first.amount > 0
      ? breakdowns.first
      : null;

  // Calculate percentage change:
  // - If both are 0 → 0.0%, noChange
  // - If previous is 0 and current > 0 → newSpending (instead of 100% hike)
  // - If current is 0 and previous > 0 → -100.0%, decrease (100% decrease)
  // - Otherwise → standard % change formula
  final double percentageChange;
  final SpendingTrend trend;

  if (previousTotal == 0.0 && total == 0.0) {
    percentageChange = 0.0;
    trend = SpendingTrend.noChange;
  } else if (previousTotal == 0.0) {
    percentageChange = 0.0;
    trend = SpendingTrend.newSpending;
  } else if (total == 0.0) {
    percentageChange = -100.0;
    trend = SpendingTrend.decrease;
  } else {
    percentageChange = ((total - previousTotal) / previousTotal) * 100;
    if (percentageChange > 0) {
      trend = SpendingTrend.increase;
    } else if (percentageChange < 0) {
      trend = SpendingTrend.decrease;
    } else {
      trend = SpendingTrend.noChange;
    }
  }

  final count = filtered.length;
  final avg = count > 0 ? total / count : 0.0;

  return PeriodStats(
    period: period,
    totalAmount: total,
    count: count,
    averageAmount: avg,
    categoryBreakdowns: breakdowns,
    topCategory: topCategory,
    previousPeriodAmount: previousTotal,
    percentageChangeFromPrevious: percentageChange,
    spendingTrend: trend,
  );
}
