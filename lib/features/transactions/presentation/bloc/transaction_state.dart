import '../../domain/entities/transaction.dart';

abstract class TransactionState {}

class TransactionInitial extends TransactionState {}

class TransactionLoading extends TransactionState {}

class TransactionLoaded extends TransactionState {
  final List<Transaction> transactions;
  TransactionLoaded(this.transactions);
}

class TransactionError extends TransactionState {
  final String message;
  TransactionError(this.message);
}

class TransactionAdded extends TransactionState {
  final Transaction transaction;
  TransactionAdded(this.transaction);
}

class TransactionUpdated extends TransactionState {
  final Transaction transaction;
  TransactionUpdated(this.transaction);
}

class TransactionDeleted extends TransactionState {
  final int id;
  TransactionDeleted(this.id);
}

class DashboardDataLoaded extends TransactionState {
  final double totalBorrowed;
  final double totalGiven;
  final double totalSpent;
  final double upcomingEMI;
  final List<Transaction> upcomingTransactions;

  DashboardDataLoaded({
    required this.totalBorrowed,
    required this.totalGiven,
    required this.totalSpent,
    required this.upcomingEMI,
    required this.upcomingTransactions,
  });
}
