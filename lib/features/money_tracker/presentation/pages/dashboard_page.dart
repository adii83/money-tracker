import 'package:flutter/material.dart';
import 'package:my_money_tracker/core/theme/app_theme.dart';
import 'package:my_money_tracker/features/money_tracker/domain/entities/transaction_entity.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/widgets/balance_summary.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/widgets/transaction_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data for UI Demonstration
    final transactions = [
      TransactionEntity(
        id: '1',
        userId: 'user1',
        amount: 5000.0,
        type: 'income',
        category: 'Salary',
        date: DateTime.now(),
        description: 'Monthly Salary',
      ),
      TransactionEntity(
        id: '2',
        userId: 'user1',
        amount: 150.0,
        type: 'expense',
        category: 'Food',
        date: DateTime.now().subtract(const Duration(days: 1)),
        description: 'Grocery Shopping',
      ),
      TransactionEntity(
        id: '3',
        userId: 'user1',
        amount: 2500.0,
        type: 'expense',
        category: 'Rent',
        date: DateTime.now().subtract(const Duration(days: 2)),
        description: 'Monthly Rent',
      ),
    ];

    final double totalIncome = 5000.0;
    final double totalExpense = 2650.0;
    final double balance = totalIncome - totalExpense;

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
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: AppColors.surfaceLight,
            child: const Icon(Icons.person, color: AppColors.primaryGold),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BalanceSummary(
              totalBalance: balance,
              income: totalIncome,
              expense: totalExpense,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Transactions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  TextButton(
                    onPressed: () {
                      // Navigate to full history
                    },
                    child: const Text(
                      'See All',
                      style: TextStyle(color: AppColors.primaryGold),
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionCard(transaction: transactions[index]);
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add Transaction Action
        },
        backgroundColor: AppColors.primaryGold,
        child: const Icon(Icons.add, color: AppColors.background),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
