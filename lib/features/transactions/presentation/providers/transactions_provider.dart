import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/database_helper.dart';
import '../../data/datasources/transaction_local_data_source.dart';
import '../../data/models/transaction_model.dart';
import '../../domain/entities/transaction_entity.dart';

final transactionDataSourceProvider = Provider<TransactionLocalDataSource>((ref) {
  return TransactionLocalDataSource(DatabaseHelper.instance);
});

class TransactionsNotifier extends AsyncNotifier<List<TransactionEntity>> {
  @override
  Future<List<TransactionEntity>> build() async {
    return await ref.read(transactionDataSourceProvider).getAllTransactions();
  }

  Future<void> addTransaction({
    required String title,
    required double amount,
    required String type,
    required String category,
    required DateTime date,
    String? note,
  }) async {
    final model = TransactionModel(
      title: title,
      amount: amount,
      type: type,
      category: category,
      date: date,
      note: note,
    );

    await ref.read(transactionDataSourceProvider).insertTransaction(model);
    ref.invalidateSelf();
  }

  Future<void> deleteTransaction(int id) async {
    await ref.read(transactionDataSourceProvider).deleteTransaction(id);
    ref.invalidateSelf();
  }
}

final transactionsProvider =
    AsyncNotifierProvider<TransactionsNotifier, List<TransactionEntity>>(
  () => TransactionsNotifier(),
);

final totalIncomeProvider = Provider<double>((ref) {
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  return transactions
      .where((t) => t.type == 'income')
      .fold(0.0, (sum, t) => sum + t.amount);
});

final totalExpenseProvider = Provider<double>((ref) {
  final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
  return transactions
      .where((t) => t.type == 'expense')
      .fold(0.0, (sum, t) => sum + t.amount);
});

final totalBalanceProvider = Provider<double>((ref) {
  final income = ref.watch(totalIncomeProvider);
  final expense = ref.watch(totalExpenseProvider);
  return income - expense;
});