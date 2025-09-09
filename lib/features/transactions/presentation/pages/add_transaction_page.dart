import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/animated_button.dart';
import '../../../../shared/widgets/animated_text_field.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../domain/entities/transaction.dart';
import '../bloc/transaction_bloc.dart';
import '../bloc/transaction_event.dart';
import '../bloc/transaction_state.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _friendNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  TransactionType _selectedType = TransactionType.expense;
  DateTime? _selectedReturnDate;
  bool _isLoading = false;

  @override
  void dispose() {
    _amountController.dispose();
    _friendNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Add Transaction'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocListener<TransactionBloc, TransactionState>(
        listener: (context, state) {
          if (state is TransactionAdded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Transaction added successfully!'),
                backgroundColor: AppTheme.success,
              ),
            );
            Navigator.pop(context);
          } else if (state is TransactionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        child: LoadingOverlay(
          isLoading: _isLoading,
          loadingMessage: 'Adding transaction...',
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Transaction Type Selection
                  _buildTypeSelection(),
                  const SizedBox(height: 24),

                  // Amount Field
                  AnimatedTextField(
                    label: 'Amount',
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter amount';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Please enter valid amount';
                      }
                      return null;
                    },
                    animationDelay: const Duration(milliseconds: 200),
                  ),
                  const SizedBox(height: 20),

                  // Friend Name (for borrowed/given)
                  if (_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given)
                    AnimatedTextField(
                      label: 'Friend\'s Name',
                      controller: _friendNameController,
                      validator: (value) {
                        if ((_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given) &&
                            (value == null || value.isEmpty)) {
                          return 'Please enter friend\'s name';
                        }
                        return null;
                      },
                      animationDelay: const Duration(milliseconds: 400),
                    ),
                  if (_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given)
                    const SizedBox(height: 20),

                  // Return Date (for borrowed/given)
                  if (_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given)
                    _buildReturnDateField(),
                  if (_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given)
                    const SizedBox(height: 20),

                  // Description
                  AnimatedTextField(
                    label: 'Description (Optional)',
                    controller: _descriptionController,
                    maxLines: 3,
                    animationDelay: const Duration(milliseconds: 600),
                  ),
                  const SizedBox(height: 32),

                  // Add Button
                  AnimatedButton(
                    text: 'Add Transaction',
                    onPressed: _addTransaction,
                    backgroundColor: AppTheme.primary,
                    animationDelay: const Duration(milliseconds: 800),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Transaction Type',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: const Duration(milliseconds: 200)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: TransactionType.values.map((type) {
            final isSelected = _selectedType == type;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedType = type;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.gray300,
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getTypeIcon(type),
                      color: isSelected ? AppTheme.white : AppTheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _getTypeLabel(type),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isSelected ? AppTheme.white : AppTheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildReturnDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Return Date',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ).animate(delay: const Duration(milliseconds: 400))
            .slideY(begin: 0.2, end: 0)
            .fadeIn(duration: const Duration(milliseconds: 300)),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _selectReturnDate,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.gray300),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  color: AppTheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text(
                  _selectedReturnDate != null
                      ? '${_selectedReturnDate!.day}/${_selectedReturnDate!.month}/${_selectedReturnDate!.year}'
                      : 'Select return date',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: _selectedReturnDate != null
                        ? Theme.of(context).textTheme.bodyMedium?.color
                        : AppTheme.gray400,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_drop_down,
                  color: AppTheme.gray400,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _getTypeLabel(TransactionType type) {
    switch (type) {
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.emi:
        return 'EMI';
      case TransactionType.borrowed:
        return 'Borrowed';
      case TransactionType.given:
        return 'Given';
    }
  }

  IconData _getTypeIcon(TransactionType type) {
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

  Future<void> _selectReturnDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() {
        _selectedReturnDate = date;
      });
    }
  }

  void _addTransaction() {
    if (_formKey.currentState!.validate()) {
      if ((_selectedType == TransactionType.borrowed || _selectedType == TransactionType.given) &&
          _selectedReturnDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select return date'),
            backgroundColor: AppTheme.error,
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      final transaction = Transaction(
        type: _selectedType,
        amount: double.parse(_amountController.text),
        friendName: _friendNameController.text.isNotEmpty ? _friendNameController.text : null,
        returnDate: _selectedReturnDate,
        description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      context.read<TransactionBloc>().add(AddTransaction(transaction));
    }
  }
}
