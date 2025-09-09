import 'package:sqflite/sqflite.dart' as sqflite;
import '../../../../core/utils/database_helper.dart';
import '../models/transaction_model.dart';
import '../../domain/entities/transaction.dart';

class TransactionLocalDataSource {
  final DatabaseHelper _databaseHelper;

  TransactionLocalDataSource(this._databaseHelper);

  Future<List<TransactionModel>> getAllTransactions() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('transactions');
    return List.generate(maps.length, (i) => TransactionModel.fromJson(maps[i]));
  }

  Future<List<TransactionModel>> getTransactionsByType(TransactionType type) async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'type = ?',
      whereArgs: [type.toString().split('.').last],
    );
    return List.generate(maps.length, (i) => TransactionModel.fromJson(maps[i]));
  }

  Future<TransactionModel> addTransaction(Transaction transaction) async {
    final db = await _databaseHelper.database;
    final transactionModel = TransactionModel.fromEntity(transaction);
    
    final id = await db.insert('transactions', transactionModel.toJson());
    return TransactionModel(
      id: id,
      type: transactionModel.type,
      amount: transactionModel.amount,
      friendName: transactionModel.friendName,
      returnDate: transactionModel.returnDate,
      description: transactionModel.description,
      createdAt: transactionModel.createdAt,
      updatedAt: transactionModel.updatedAt,
    );
  }

  Future<TransactionModel> updateTransaction(Transaction transaction) async {
    final db = await _databaseHelper.database;
    final transactionModel = TransactionModel.fromEntity(transaction);
    
    await db.update(
      'transactions',
      transactionModel.toJson(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
    return transactionModel;
  }

  Future<void> deleteTransaction(int id) async {
    final db = await _databaseHelper.database;
    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<TransactionModel>> getUpcomingTransactions() async {
    final db = await _databaseHelper.database;
    final now = DateTime.now();
    final List<Map<String, dynamic>> maps = await db.query(
      'transactions',
      where: 'return_date IS NOT NULL AND return_date > ?',
      whereArgs: [now.toIso8601String()],
      orderBy: 'return_date ASC',
    );
    return List.generate(maps.length, (i) => TransactionModel.fromJson(maps[i]));
  }

  Future<double> getTotalAmountByType(TransactionType type) async {
    final db = await _databaseHelper.database;
    final result = await db.rawQuery(
      'SELECT SUM(amount) as total FROM transactions WHERE type = ?',
      [type.toString().split('.').last],
    );
    return result.first['total'] as double? ?? 0.0;
  }
}
