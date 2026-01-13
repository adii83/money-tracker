import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:my_money_tracker/features/money_tracker/data/models/transaction_model.dart';
import 'package:my_money_tracker/features/money_tracker/domain/entities/transaction_entity.dart';
import 'package:my_money_tracker/features/money_tracker/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final SupabaseClient supabaseClient;

  TransactionRepositoryImpl(this.supabaseClient);

  @override
  Future<List<TransactionEntity>> getTransactions(String userId) async {
    final response = await supabaseClient
        .from('transactions')
        .select()
        .eq('user_id', userId)
        .order('date', ascending: false);

    final List<dynamic> data = response as List<dynamic>;
    return data.map((json) => TransactionModel.fromJson(json)).toList();
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await supabaseClient.from('transactions').insert(model.toJson());
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await supabaseClient.from('transactions').delete().eq('id', id);
  }

  @override
  Future<double> getBalance(String userId) async {
    final income = await getTotalIncome(userId);
    final expense = await getTotalExpense(userId);
    return income - expense;
  }

  @override
  Future<double> getTotalIncome(String userId) async {
    final response = await supabaseClient
        .from('transactions')
        .select('amount')
        .eq('user_id', userId)
        .eq('type', 'income');

    final List<dynamic> data = response as List<dynamic>;
    if (data.isEmpty) return 0.0;
    return data.fold<double>(
      0.0,
      (double sum, dynamic item) => sum + (item['amount'] as num).toDouble(),
    );
  }

  @override
  Future<double> getTotalExpense(String userId) async {
    final response = await supabaseClient
        .from('transactions')
        .select('amount')
        .eq('user_id', userId)
        .eq('type', 'expense');

    final List<dynamic> data = response as List<dynamic>;
    if (data.isEmpty) return 0.0;
    return data.fold<double>(
      0.0,
      (double sum, dynamic item) => sum + (item['amount'] as num).toDouble(),
    );
  }
}
