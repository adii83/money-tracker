import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  final String? id;
  final String userId;
  final double amount;
  final String type; // 'income' or 'expense'
  final String category;
  final DateTime date;
  final String? description;
  final DateTime? createdAt;

  const TransactionEntity({
    this.id,
    required this.userId,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.description,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    amount,
    type,
    category,
    date,
    description,
    createdAt,
  ];
}
