import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/database_helper.dart';

class BudgetItem {
  final int id;
  final String category;
  final double monthlyLimit;

  BudgetItem({
    required this.id,
    required this.category,
    required this.monthlyLimit,
  });

  factory BudgetItem.fromMap(Map<String, dynamic> map) {
    return BudgetItem(
      id: map['id'] as int,
      category: map['category'] as String,
      monthlyLimit: (map['monthlyLimit'] as num).toDouble(),
    );
  }
}

class BudgetsNotifier extends AsyncNotifier<List<BudgetItem>> {
  @override
  Future<List<BudgetItem>> build() async {
    final db = await DatabaseHelper.instance.database;
    final maps = await db.query('budgets');
    return maps.map((m) => BudgetItem.fromMap(m)).toList();
  }

  Future<void> updateBudgetLimit(String category, double newLimit) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      'budgets',
      {'monthlyLimit': newLimit},
      where: 'category = ?',
      whereArgs: [category],
    );
    ref.invalidateSelf();
  }
}

final budgetsProvider =
    AsyncNotifierProvider<BudgetsNotifier, List<BudgetItem>>(
  () => BudgetsNotifier(),
);