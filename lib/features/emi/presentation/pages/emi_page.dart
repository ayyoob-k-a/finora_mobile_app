import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/animated_button.dart';

class EMIPage extends StatefulWidget {
  const EMIPage({super.key});

  @override
  State<EMIPage> createState() => _EMIPageState();
}

class _EMIPageState extends State<EMIPage> {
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
                        'EMI Management',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppTheme.gray900,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate()
                          .slideX(begin: -0.3, end: 0)
                          .fadeIn(duration: const Duration(milliseconds: 600)),
                      
                      Text(
                        'Track and manage your loan payments',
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
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withOpacity(0.3),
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
              
              // EMI Summary
              _buildEMISummary(),
              
              const SizedBox(height: 30),
              
              // Active EMIs
              _buildActiveEMIs(),
              
              const SizedBox(height: 30),
              
              // EMI Calculator
              _buildEMICalculator(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEMISummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primary,
            AppTheme.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total EMI Payments',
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
                  'Active Loans',
                  '3',
                  Icons.credit_card,
                  const Duration(milliseconds: 1000),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildSummaryItem(
                  'This Month',
                  '₹18,500',
                  Icons.calendar_today,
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

  Widget _buildActiveEMIs() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Active EMIs',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppTheme.gray900,
            fontWeight: FontWeight.bold,
          ),
        ).animate(delay: const Duration(milliseconds: 1400))
            .slideY(begin: 0.3, end: 0)
            .fadeIn(duration: const Duration(milliseconds: 600)),
        
        const SizedBox(height: 16),
        
        _buildEMICard(
          'Home Loan',
          '₹12,500',
          '15/12/2024',
          '₹2,50,000',
          AppTheme.primary,
          const Duration(milliseconds: 1600),
        ),
        
        const SizedBox(height: 12),
        
        _buildEMICard(
          'Car Loan',
          '₹4,200',
          '20/12/2024',
          '₹85,000',
          AppTheme.success,
          const Duration(milliseconds: 1800),
        ),
        
        const SizedBox(height: 12),
        
        _buildEMICard(
          'Personal Loan',
          '₹1,800',
          '25/12/2024',
          '₹45,000',
          Colors.orange,
          const Duration(milliseconds: 2000),
        ),
      ],
    );
  }

  Widget _buildEMICard(String title, String emiAmount, String dueDate, String remainingAmount, Color color, Duration delay) {
    return Container(
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.credit_card,
                      color: color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.gray900,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Active',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: _buildEMIDetail('EMI Amount', emiAmount),
              ),
              Expanded(
                child: _buildEMIDetail('Due Date', dueDate),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          _buildEMIDetail('Remaining Amount', remainingAmount),
        ],
      ),
    ).animate(delay: delay)
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.0, 1.0))
        .fadeIn(duration: const Duration(milliseconds: 600));
  }

  Widget _buildEMIDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppTheme.gray500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppTheme.gray900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildEMICalculator() {
    return Container(
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'EMI Calculator',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.gray900,
              fontWeight: FontWeight.bold,
            ),
          ).animate(delay: const Duration(milliseconds: 2200))
              .slideY(begin: 0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 20),
          
          Text(
            'Calculate your EMI for any loan amount',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.gray600,
            ),
          ).animate(delay: const Duration(milliseconds: 2400))
              .slideY(begin: 0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 20),
          
          AnimatedButton(
            text: 'Calculate EMI',
            onPressed: () {
              // Navigate to EMI calculator
            },
            icon: Icons.calculate,
            animationDelay: const Duration(milliseconds: 2600),
          ),
        ],
      ),
    );
  }
}
