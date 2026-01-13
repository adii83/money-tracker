import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';
import 'package:my_money_tracker/core/theme/app_theme.dart';
import 'package:my_money_tracker/features/auth/presentation/pages/profile_page.dart';
import 'package:my_money_tracker/features/money_tracker/data/repositories/transaction_repository_impl.dart';
import 'package:my_money_tracker/features/money_tracker/domain/entities/transaction_entity.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/pages/add_transaction_page.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/widgets/balance_summary.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/widgets/transaction_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late TransactionRepositoryImpl _repository;
  List<TransactionEntity> _transactions = [];
  double _totalBalance = 0;
  double _totalIncome = 0;
  double _totalExpense = 0;
  bool _isLoading = true;
  String _userInitials = '';

  @override
  void initState() {
    super.initState();
    // Initialize repository with Supabase client
    _repository = TransactionRepositoryImpl(Supabase.instance.client);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user != null) {
        final transactions = await _repository.getTransactions(user.id);
        final balance = await _repository.getBalance(user.id);
        final income = await _repository.getTotalIncome(user.id);
        final expense = await _repository.getTotalExpense(user.id);

        // Fetch profile for initials
        String initials = 'U';
        try {
          final profile = await Supabase.instance.client
              .from('profiles')
              .select('full_name')
              .eq('id', user.id)
              .maybeSingle();

          if (profile != null && profile['full_name'] != null) {
            final name = profile['full_name'] as String;
            if (name.isNotEmpty) {
              initials = name[0].toUpperCase();
            }
          }
        } catch (_) {
          // Fallback to defaults
        }

        if (mounted) {
          setState(() {
            _transactions = transactions;
            _totalBalance = balance;
            _totalIncome = income;
            _totalExpense = expense;
            _userInitials = initials;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading data: $e'),
            backgroundColor: AppColors.expenseRed,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _navigateToAddTransaction() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTransactionPage()),
    );
    if (result == true) _loadData();
  }

  void _navigateToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );
  }

  void _showTransactionDetails(TransactionEntity transaction) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final isIncome = transaction.type == 'income';
        final amountColor = isIncome
            ? AppColors.incomeGreen
            : AppColors.expenseRed;
        final icon = isIncome ? Icons.arrow_downward : Icons.arrow_upward;
        final formattedAmount = NumberFormat.currency(
          locale: 'id_ID',
          symbol: 'Rp ',
          decimalDigits: 0,
        ).format(transaction.amount);
        final formattedDate = DateFormat(
          'EEEE, d MMMM y',
          'id_ID',
        ).format(transaction.date);

        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textSecondary.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: amountColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: amountColor, size: 32),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction.category,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text(
                          formattedDate,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(color: AppColors.textSecondary),
              const SizedBox(height: 16),
              _buildDetailRow(
                'Amount',
                isIncome ? '+ $formattedAmount' : '- $formattedAmount',
                valueColor: amountColor,
              ),
              const SizedBox(height: 16),
              _buildDetailRow(
                'Description',
                (transaction.description?.isNotEmpty ?? false)
                    ? transaction.description!
                    : '-',
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: valueColor ?? AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Money Tracker',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.textSecondary),
            onPressed: _loadData,
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _navigateToProfile,
            child: CircleAvatar(
              backgroundColor: AppColors.surfaceLight,
              child: Text(
                _userInitials.isNotEmpty ? _userInitials : 'U',
                style: const TextStyle(
                  color: AppColors.primaryGold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primaryGold),
            )
          : RefreshIndicator(
              onRefresh: _loadData,
              color: AppColors.primaryGold,
              backgroundColor: AppColors.surface,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BalanceSummary(
                      totalBalance: _totalBalance,
                      income: _totalIncome,
                      expense: _totalExpense,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                      child: Text(
                        'Recent Transactions',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    if (_transactions.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Text(
                            'No transactions yet.\nTap + to add one.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      )
                    else
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _transactions.length,
                        itemBuilder: (context, index) {
                          final transaction = _transactions[index];
                          return TransactionCard(
                            transaction: transaction,
                            onTap: () => _showTransactionDetails(transaction),
                          );
                        },
                      ),
                    const SizedBox(height: 80), // Space for FAB
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddTransaction,
        backgroundColor: AppColors.primaryGold,
        child: const Icon(Icons.add, color: AppColors.background),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
