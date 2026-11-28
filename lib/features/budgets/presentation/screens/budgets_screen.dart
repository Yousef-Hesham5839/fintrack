import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../transactions/presentation/providers/transactions_provider.dart';
import '../providers/budgets_provider.dart';

class BudgetsScreen extends ConsumerWidget {
  const BudgetsScreen({super.key});

  void _showEditBudgetDialog(BuildContext context, WidgetRef ref, BudgetItem budget) {
    final controller = TextEditingController(text: budget.monthlyLimit.toStringAsFixed(0));

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit ${budget.category} Budget'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Monthly Limit (EGP)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              final val = double.tryParse(controller.text.trim());
              if (val != null && val > 0) {
                await ref.read(budgetsProvider.notifier).updateBudgetLimit(budget.category, val);
                if (ctx.mounted) Navigator.pop(ctx);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProvider);
    final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];

    final Map<String, double> spentByCategory = {};
    for (var tx in transactions.where((t) => t.type == 'expense')) {
      spentByCategory[tx.category] = (spentByCategory[tx.category] ?? 0) + tx.amount;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Budgets 🎯'),
      ),
      body: budgetsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (budgets) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: budgets.length,
            itemBuilder: (context, index) {
              final budget = budgets[index];
              final spent = spentByCategory[budget.category] ?? 0.0;
              final progress = (spent / budget.monthlyLimit).clamp(0.0, 1.0);
              final isOverBudget = spent > budget.monthlyLimit;

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                budget.category,
                                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                              ),
                              if (isOverBudget) ...[
                                const SizedBox(width: 8),
                                const Icon(Icons.warning_amber_rounded, color: AppTheme.expense, size: 20),
                              ],
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, size: 20, color: Colors.grey),
                            onPressed: () => _showEditBudgetDialog(context, ref, budget),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(8),
                        backgroundColor: Colors.grey[800],
                        color: isOverBudget ? AppTheme.expense : AppTheme.primary,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Spent: ${spent.toStringAsFixed(0)} EGP',
                            style: TextStyle(
                              color: isOverBudget ? AppTheme.expense : Colors.grey[300],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Limit: ${budget.monthlyLimit.toStringAsFixed(0)} EGP',
                            style: TextStyle(color: Colors.grey[400]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}