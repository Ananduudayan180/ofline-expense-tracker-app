import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/expense_local_data_source.dart';
import '../../data/repositories/expense_repository_impl.dart';
import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';

// Data Source Provider
final expenseLocalDataSourceProvider = Provider<ExpenseLocalDataSource>((ref) {
  return ExpenseLocalDataSourceImpl();
});

// Repository Provider
final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  final dataSource = ref.watch(expenseLocalDataSourceProvider);
  return ExpenseRepositoryImpl(localDataSource: dataSource);
});

// Expense List Notifier
class ExpenseListNotifier extends AsyncNotifier<List<Expense>> {
  @override
  Future<List<Expense>> build() async {
    final repository = ref.watch(expenseRepositoryProvider);
    return repository.getAllExpenses();
  }

  Future<void> addExpense(Expense expense) async {
    final previousState = state;
    try {
      final repository = ref.read(expenseRepositoryProvider);
      await repository.addExpense(expense);
      final updated = await repository.getAllExpenses();
      state = AsyncData(updated);
    } catch (_) {
      state = previousState;
      rethrow;
    }
  }

  Future<void> updateExpense(Expense expense) async {
    final previousState = state;
    try {
      final repository = ref.read(expenseRepositoryProvider);
      await repository.updateExpense(expense);
      final updated = await repository.getAllExpenses();
      state = AsyncData(updated);
    } catch (_) {
      state = previousState;
      rethrow;
    }
  }

  Future<void> deleteExpense(String id) async {
    final previousState = state;
    try {
      final repository = ref.read(expenseRepositoryProvider);
      await repository.deleteExpense(id);
      final updated = await repository.getAllExpenses();
      state = AsyncData(updated);
    } catch (_) {
      state = previousState;
      rethrow;
    }
  }
}

final expenseListProvider =
    AsyncNotifierProvider<ExpenseListNotifier, List<Expense>>(
      ExpenseListNotifier.new,
    );
