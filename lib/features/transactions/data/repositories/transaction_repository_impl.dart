import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource _localDataSource;

  TransactionRepositoryImpl(this._localDataSource);

  @override
  Future<List<Transaction>> getAllTransactions() async {
    return await _localDataSource.getAllTransactions();
  }

  @override
  Future<List<Transaction>> getTransactionsByType(TransactionType type) async {
    return await _localDataSource.getTransactionsByType(type);
  }

  @override
  Future<Transaction> addTransaction(Transaction transaction) async {
    return await _localDataSource.addTransaction(transaction);
  }

  @override
  Future<Transaction> updateTransaction(Transaction transaction) async {
    return await _localDataSource.updateTransaction(transaction);
  }

  @override
  Future<void> deleteTransaction(int id) async {
    return await _localDataSource.deleteTransaction(id);
  }

  @override
  Future<List<Transaction>> getUpcomingTransactions() async {
    return await _localDataSource.getUpcomingTransactions();
  }

  @override
  Future<double> getTotalAmountByType(TransactionType type) async {
    return await _localDataSource.getTotalAmountByType(type);
  }
}
