import 'package:my_money_tracker/features/money_tracker/domain/entities/transaction_entity.dart';

abstract class TransactionRepository {
  Future<List<TransactionEntity>> getTransactions(String userId);
  Future<void> addTransaction(TransactionEntity transaction);
  Future<void> deleteTransaction(String id);
  Future<double> getBalance(String userId);
  Future<double> getTotalIncome(String userId);
  Future<double> getTotalExpense(String userId);
}
