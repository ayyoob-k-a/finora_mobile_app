import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/entities/transaction.dart';
import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_event.dart';
import '../bloc/transaction_state.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> with TickerProviderStateMixin {
  late TabController _tabController;
  TransactionType _selectedFilter = TransactionType.expense;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    context.read<TransactionBloc>().add(LoadTransactions());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          onTap: (index) {
            setState(() {
              _selectedFilter = TransactionType.values[index];
            });
            context.read<TransactionBloc>().add(LoadTransactionsByType(_selectedFilter));
          },
          tabs: const [
            Tab(text: 'Expenses'),
            Tab(text: 'EMI'),
            Tab(text: 'Borrowed'),
            Tab(text: 'Given'),
          ],
        ),
      ),
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
            return const LoadingWidget(message: 'Loading transactions...');
          } else if (state is TransactionLoaded) {
            return _buildTransactionList(state.transactions);
          } else if (state is TransactionError) {
            return _buildErrorState(state.message);
          }
          return const LoadingWidget(message: 'Loading...');
        },
      ),
    );
  }

  Widget _buildTransactionList(List<Transaction> transactions) {
    if (transactions.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return _buildTransactionCard(transaction, index);
      },
    );
  }

  Widget _buildTransactionCard(Transaction transaction, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: _getTransactionColor(transaction.type).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getTransactionIcon(transaction.type),
            color: _getTransactionColor(transaction.type),
            size: 24,
          ),
        ),
        title: Text(
          _getTransactionTitle(transaction),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              _getTransactionSubtitle(transaction),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
              ),
            ),
            if (transaction.returnDate != null) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 14,
                    color: _getReturnDateColor(transaction.returnDate!),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _getReturnDateText(transaction.returnDate!),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: _getReturnDateColor(transaction.returnDate!),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '₹${transaction.amount.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: _getTransactionColor(transaction.type),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _getTransactionTime(transaction),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: Duration(milliseconds: 100 * index))
        .slideX(begin: 0.3, end: 0)
        .fadeIn(duration: const Duration(milliseconds: 400));
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long,
              size: 80,
              color: AppTheme.gray400,
            ),
            const SizedBox(height: 16),
            Text(
              'No transactions found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppTheme.gray400,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start by adding your first transaction',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.gray400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 80,
              color: AppTheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Error loading transactions',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppTheme.error,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.gray400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<TransactionBloc>().add(LoadTransactions());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  String _getTransactionTitle(Transaction transaction) {
    switch (transaction.type) {
      case TransactionType.borrowed:
        return 'Borrowed from ${transaction.friendName ?? 'Friend'}';
      case TransactionType.given:
        return 'Given to ${transaction.friendName ?? 'Friend'}';
      case TransactionType.emi:
        return 'EMI Payment';
      case TransactionType.expense:
        return transaction.description ?? 'Expense';
    }
  }

  String _getTransactionSubtitle(Transaction transaction) {
    if (transaction.description != null && transaction.type != TransactionType.expense) {
      return transaction.description!;
    }
    return _getTransactionTypeLabel(transaction.type);
  }

  String _getTransactionTypeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.emi:
        return 'EMI Payment';
      case TransactionType.borrowed:
        return 'Borrowed Money';
      case TransactionType.given:
        return 'Given Money';
    }
  }

  Color _getTransactionColor(TransactionType type) {
    switch (type) {
      case TransactionType.borrowed:
        return AppTheme.error;
      case TransactionType.given:
        return AppTheme.success;
      case TransactionType.emi:
        return AppTheme.primary;
      case TransactionType.expense:
        return AppTheme.warning;
    }
  }

  IconData _getTransactionIcon(TransactionType type) {
    switch (type) {
      case TransactionType.expense:
        return Icons.shopping_cart;
      case TransactionType.emi:
        return Icons.credit_card;
      case TransactionType.borrowed:
        return Icons.arrow_downward;
      case TransactionType.given:
        return Icons.arrow_upward;
    }
  }

  String _getTransactionTime(Transaction transaction) {
    final now = DateTime.now();
    final difference = now.difference(transaction.createdAt).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (difference < 7) {
      return '$difference days ago';
    } else if (difference < 30) {
      final weeks = (difference / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else {
      final months = (difference / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    }
  }

  String _getReturnDateText(DateTime returnDate) {
    final now = DateTime.now();
    final difference = returnDate.difference(now).inDays;
    
    if (difference == 0) {
      return 'Due today';
    } else if (difference == 1) {
      return 'Due tomorrow';
    } else if (difference > 0) {
      return 'Due in $difference days';
    } else {
      return 'Overdue by ${-difference} days';
    }
  }

  Color _getReturnDateColor(DateTime returnDate) {
    final now = DateTime.now();
    final difference = returnDate.difference(now).inDays;
    
    if (difference < 0) {
      return AppTheme.error;
    } else if (difference <= 1) {
      return AppTheme.warning;
    } else {
      return AppTheme.success;
    }
  }
}
