import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/entities/transaction.dart';
import 'transaction_event.dart';
import 'transaction_state.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepository _transactionRepository;

  TransactionBloc(this._transactionRepository) : super(TransactionInitial()) {
    on<LoadTransactions>(_onLoadTransactions);
    on<LoadTransactionsByType>(_onLoadTransactionsByType);
    on<AddTransaction>(_onAddTransaction);
    on<UpdateTransaction>(_onUpdateTransaction);
    on<DeleteTransaction>(_onDeleteTransaction);
    on<LoadUpcomingTransactions>(_onLoadUpcomingTransactions);
    on<LoadDashboardData>(_onLoadDashboardData);
  }

  Future<void> _onLoadTransactions(
    LoadTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    try {
      final transactions = await _transactionRepository.getAllTransactions();
      emit(TransactionLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onLoadTransactionsByType(
    LoadTransactionsByType event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    try {
      final transactions = await _transactionRepository.getTransactionsByType(event.type);
      emit(TransactionLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onAddTransaction(
    AddTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      final transaction = await _transactionRepository.addTransaction(event.transaction);
      emit(TransactionAdded(transaction));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onUpdateTransaction(
    UpdateTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      final transaction = await _transactionRepository.updateTransaction(event.transaction);
      emit(TransactionUpdated(transaction));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onDeleteTransaction(
    DeleteTransaction event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      await _transactionRepository.deleteTransaction(event.id);
      emit(TransactionDeleted(event.id));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onLoadUpcomingTransactions(
    LoadUpcomingTransactions event,
    Emitter<TransactionState> emit,
  ) async {
    try {
      final transactions = await _transactionRepository.getUpcomingTransactions();
      emit(TransactionLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> _onLoadDashboardData(
    LoadDashboardData event,
    Emitter<TransactionState> emit,
  ) async {
    emit(TransactionLoading());
    try {
      final totalBorrowed = await _transactionRepository.getTotalAmountByType(TransactionType.borrowed);
      final totalGiven = await _transactionRepository.getTotalAmountByType(TransactionType.given);
      final totalSpent = await _transactionRepository.getTotalAmountByType(TransactionType.expense);
      final upcomingEMI = await _transactionRepository.getTotalAmountByType(TransactionType.emi);
      final upcomingTransactions = await _transactionRepository.getUpcomingTransactions();

      emit(DashboardDataLoaded(
        totalBorrowed: totalBorrowed,
        totalGiven: totalGiven,
        totalSpent: totalSpent,
        upcomingEMI: upcomingEMI,
        upcomingTransactions: upcomingTransactions,
      ));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}
