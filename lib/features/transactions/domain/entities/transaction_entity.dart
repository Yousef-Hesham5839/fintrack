import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  final int? id;
  final String title;
  final double amount;
  final String type; // 'income' or 'expense'
  final String category;
  final DateTime date;
  final String? note;

  const TransactionEntity({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.note,
  });

  @override
  List<Object?> get props => [id, title, amount, type, category, date, note];
}