import '../../domain/entities/transaction.dart';

abstract class TransactionEvent {}

class LoadTransactions extends TransactionEvent {}

class LoadTransactionsByType extends TransactionEvent {
  final TransactionType type;
  LoadTransactionsByType(this.type);
}

class AddTransaction extends TransactionEvent {
  final Transaction transaction;
  AddTransaction(this.transaction);
}

class UpdateTransaction extends TransactionEvent {
  final Transaction transaction;
  UpdateTransaction(this.transaction);
}

class DeleteTransaction extends TransactionEvent {
  final int id;
  DeleteTransaction(this.id);
}

class LoadUpcomingTransactions extends TransactionEvent {}

class LoadDashboardData extends TransactionEvent {}
