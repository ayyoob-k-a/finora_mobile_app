import 'package:equatable/equatable.dart';

enum TransactionType {
  expense,
  emi,
  borrowed,
  given,
}

class Transaction extends Equatable {
  final int? id;
  final TransactionType type;
  final double amount;
  final String? friendName;
  final DateTime? returnDate;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Transaction({
    this.id,
    required this.type,
    required this.amount,
    this.friendName,
    this.returnDate,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        type,
        amount,
        friendName,
        returnDate,
        description,
        createdAt,
        updatedAt,
      ];

  Transaction copyWith({
    int? id,
    TransactionType? type,
    double? amount,
    String? friendName,
    DateTime? returnDate,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Transaction(
      id: id ?? this.id,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      friendName: friendName ?? this.friendName,
      returnDate: returnDate ?? this.returnDate,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
