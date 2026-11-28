import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../providers/transactions_provider.dart';

class AddTransactionSheet extends ConsumerStatefulWidget {
  const AddTransactionSheet({super.key});

  @override
  ConsumerState<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends ConsumerState<AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  String _type = 'expense';
  String _category = 'Food';

  final List<String> _expenseCategories = ['Food', 'Transport', 'Shopping', 'Bills', 'Health', 'Other'];
  final List<String> _incomeCategories = ['Salary', 'Freelance', 'Investment', 'Gift'];

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(transactionsProvider.notifier).addTransaction(
            title: _titleController.text.trim(),
            amount: double.parse(_amountController.text.trim()),
            type: _type,
            category: _category,
            date: DateTime.now(),
          );
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = _type == 'expense' ? _expenseCategories : _incomeCategories;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Add Transaction',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Expense')),
                    selected: _type == 'expense',
                    selectedColor: AppTheme.expense.withValues(alpha: 0.2),
                    labelStyle: TextStyle(
                      color: _type == 'expense' ? AppTheme.expense : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (_) => setState(() {
                      _type = 'expense';
                      _category = _expenseCategories.first;
                    }),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ChoiceChip(
                    label: const Center(child: Text('Income')),
                    selected: _type == 'income',
                    selectedColor: AppTheme.income.withValues(alpha: 0.2),
                    labelStyle: TextStyle(
                      color: _type == 'income' ? AppTheme.income : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (_) => setState(() {
                      _type = 'income';
                      _category = _incomeCategories.first;
                    }),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title (e.g. Lunch, Salary)'),
              validator: (v) => v == null || v.isEmpty ? 'Enter a title' : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount (EGP)'),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Enter amount';
                if (double.tryParse(v) == null) return 'Enter a valid number';
                return null;
              },
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Category'),
              items: categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _category = val);
              },
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _submit,
              child: const Text('Save Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}