import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/constants/app_constants.dart';

class ExpensesPage extends StatefulWidget {
  const ExpensesPage({super.key});

  @override
  State<ExpensesPage> createState() => _ExpensesPageState();
}

class _ExpensesPageState extends State<ExpensesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.gray100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Expense Tracking',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppTheme.gray900,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate()
                          .slideX(begin: -0.3, end: 0)
                          .fadeIn(duration: const Duration(milliseconds: 600)),
                      
                      Text(
                        'Monitor your daily spending',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.gray600,
                        ),
                      ).animate(delay: const Duration(milliseconds: 200))
                          .slideX(begin: -0.3, end: 0)
                          .fadeIn(duration: const Duration(milliseconds: 600)),
                    ],
                  ),
                  
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.success,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.success.withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      color: AppTheme.white,
                    ),
                  ).animate(delay: const Duration(milliseconds: 400))
                      .scale(duration: const Duration(milliseconds: 600))
                      .fadeIn(duration: const Duration(milliseconds: 600)),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // Monthly Summary
              _buildMonthlySummary(),
              
              const SizedBox(height: 30),
              
              // Expense Categories
              _buildExpenseCategories(),
              
              const SizedBox(height: 30),
              
              // Recent Expenses
              _buildRecentExpenses(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonthlySummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.success,
            AppTheme.success,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.success.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This Month\'s Spending',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.white,
            ),
          ).animate(delay: const Duration(milliseconds: 600))
              .slideY(begin: 0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 8),
          
          Text(
            '₹18,500',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              color: AppTheme.white,
              fontWeight: FontWeight.bold,
            ),
          ).animate(delay: const Duration(milliseconds: 800))
              .slideY(begin: 0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  'Budget',
                  '₹25,000',
                  Icons.account_balance_wallet,
                  const Duration(milliseconds: 1000),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildSummaryItem(
                  'Remaining',
                  '₹6,500',
                  Icons.savings,
                  const Duration(milliseconds: 1200),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon, Duration delay) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppTheme.white.withOpacity(0.8),
          size: 20,
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.white.withOpacity(0.8),
              ),
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ).animate(delay: delay)
        .slideX(begin: 0.3, end: 0)
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  Widget _buildExpenseCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Expense Categories',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppTheme.gray900,
            fontWeight: FontWeight.bold,
          ),
        ).animate(delay: const Duration(milliseconds: 1400))
            .slideY(begin: 0.3, end: 0)
            .fadeIn(duration: const Duration(milliseconds: 600)),
        
        const SizedBox(height: 16),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                'Food & Dining',
                '₹4,200',
                Icons.restaurant,
                AppTheme.primary,
                const Duration(milliseconds: 1600),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                'Transport',
                '₹2,800',
                Icons.directions_car,
                AppTheme.success,
                const Duration(milliseconds: 1800),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                'Shopping',
                '₹3,500',
                Icons.shopping_bag,
                Colors.orange,
                const Duration(milliseconds: 2000),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                'Entertainment',
                '₹1,800',
                Icons.movie,
                Colors.purple,
                const Duration(milliseconds: 2200),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                'Bills & Utilities',
                '₹3,200',
                Icons.receipt,
                Colors.red,
                const Duration(milliseconds: 2400),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildCategoryCard(
                'Others',
                '₹3,000',
                Icons.more_horiz,
                AppTheme.gray500,
                const Duration(milliseconds: 2600),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard(String category, String amount, IconData icon, Color color, Duration delay) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.gray200,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          
          const SizedBox(height: 8),
          
          Text(
            category,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.gray600,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 4),
          
          Text(
            amount,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.gray900,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ).animate(delay: delay)
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.0, 1.0))
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  Widget _buildRecentExpenses() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Expenses',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppTheme.gray900,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // Navigate to all expenses
              },
              child: Text(
                'View All',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppTheme.success,
                ),
              ),
            ),
          ],
        ).animate(delay: const Duration(milliseconds: 2800))
            .slideY(begin: 0.3, end: 0)
            .fadeIn(duration: const Duration(milliseconds: 600)),
        
        const SizedBox(height: 16),
        
        Container(
          decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppTheme.gray200,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildExpenseItem(
                'Grocery Shopping',
                'Today, 2:30 PM',
                '-₹450',
                Icons.shopping_cart,
                AppTheme.primary,
                const Duration(milliseconds: 3000),
              ),
              _buildExpenseItem(
                'Uber Ride',
                'Today, 1:15 PM',
                '-₹120',
                Icons.directions_car,
                AppTheme.success,
                const Duration(milliseconds: 3200),
              ),
              _buildExpenseItem(
                'Coffee',
                'Today, 10:30 AM',
                '-₹80',
                Icons.local_cafe,
                Colors.orange,
                const Duration(milliseconds: 3400),
              ),
              _buildExpenseItem(
                'Movie Tickets',
                'Yesterday, 8:00 PM',
                '-₹600',
                Icons.movie,
                Colors.purple,
                const Duration(milliseconds: 3600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExpenseItem(String title, String time, String amount, IconData icon, Color color, Duration delay) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          
          const SizedBox(width: 12),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.gray900,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  time,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.gray500,
                  ),
                ),
              ],
            ),
          ),
          
          Text(
            amount,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ).animate(delay: delay)
        .slideX(begin: 0.3, end: 0)
        .fadeIn(duration: const Duration(milliseconds: 600));
  }
}
