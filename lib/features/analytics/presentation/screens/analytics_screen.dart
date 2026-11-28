import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../transactions/presentation/providers/transactions_provider.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  static const Map<String, Color> categoryColors = {
    'Food': Color(0xFF00BFA5),
    'Transport': Color(0xFF3B82F6),
    'Shopping': Color(0xFFF59E0B),
    'Bills': Color(0xFFEF4444),
    'Health': Color(0xFFEC4899),
    'Other': Color(0xFF8B5CF6),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionsProvider).valueOrNull ?? [];
    final expenses = transactions.where((t) => t.type == 'expense').toList();
    final totalExpense = expenses.fold(0.0, (sum, t) => sum + t.amount);

    final Map<String, double> categoryTotals = {};
    for (var tx in expenses) {
      categoryTotals[tx.category] = (categoryTotals[tx.category] ?? 0) + tx.amount;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spending Analytics 📊'),
      ),
      body: expenses.isEmpty
          ? Center(
              child: Text(
                'No expenses recorded yet.\nAdd some expenses to see analytics!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[400], fontSize: 15),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            'Expenses by Category',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 220,
                            child: PieChart(
                              PieChartData(
                                sectionsSpace: 3,
                                centerSpaceRadius: 48,
                                sections: categoryTotals.entries.map((entry) {
                                  final percentage = (entry.value / totalExpense) * 100;
                                  final color = categoryColors[entry.key] ?? AppTheme.primary;

                                  return PieChartSectionData(
                                    color: color,
                                    value: entry.value,
                                    title: '${percentage.toStringAsFixed(0)}%',
                                    radius: 60,
                                    titleStyle: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Category Breakdown',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  ...categoryTotals.entries.map((entry) {
                    final color = categoryColors[entry.key] ?? AppTheme.primary;
                    final percentage = (entry.value / totalExpense) * 100;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.2),
                          child: Icon(Icons.circle, color: color, size: 16),
                        ),
                        title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('${percentage.toStringAsFixed(1)}% of total spending'),
                        trailing: Text(
                          '${entry.value.toStringAsFixed(0)} EGP',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}