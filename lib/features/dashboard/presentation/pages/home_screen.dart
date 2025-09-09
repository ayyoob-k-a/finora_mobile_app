import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_manager.dart';
import '../../../../core/services/finbot_message_service.dart';
import '../../../../shared/widgets/finbot_widget.dart';
import '../../../../shared/widgets/theme_toggle.dart';
import '../../../../shared/widgets/custom_bottom_navigation.dart';
import '../../../../shared/widgets/loading_widget.dart';
import 'dashboard_page.dart';
import 'emi_page.dart';
import 'expenses_page.dart';
import 'profile_page.dart';
import '../../../transactions/presentation/pages/add_transaction_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late PageController _pageController;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;
  bool _isLoading = false;

  final List<Widget> _pages = [
    const DashboardPage(),
    const EMIPage(),
    const ExpensesPage(),
    const ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fabController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _fabAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeInOut,
    ));
    _fabController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    if (index == 1) {
      // Navigate to Add Transaction page
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AddTransactionPage(),
        ),
      );
    } else {
      setState(() {
        _currentIndex = index;
      });
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  String _getFinBotMessage() {
    switch (_currentIndex) {
      case 0:
        return FinBotMessageService.getRandomMessage('dashboard');
      case 1:
        return FinBotMessageService.getRandomMessage('emi');
      case 2:
        return FinBotMessageService.getRandomMessage('expenses');
      case 3:
        return FinBotMessageService.getRandomMessage('credit_score');
      default:
        return FinBotMessageService.getRandomMessage('motivational');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeManager>(
      builder: (context, themeManager, child) {
        return Scaffold(
          backgroundColor: themeManager.isDarkMode ? AppTheme.darkBackground : AppTheme.gray100,
          appBar: AppBar(
            backgroundColor: themeManager.isDarkMode ? AppTheme.darkSurface : AppTheme.white,
            elevation: 0,
            title: Text(
              'Finora',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: themeManager.isDarkMode ? AppTheme.darkText : AppTheme.primary,
              ),
            ),
            centerTitle: true,
            actions: [
              AnimatedThemeToggle(
                size: 50,
              ).animate()
                  .fadeIn(duration: const Duration(milliseconds: 800))
                  .slideX(begin: 0.3, end: 0),
              const SizedBox(width: 16),
            ],
          ),
          body: LoadingOverlay(
            isLoading: _isLoading,
            loadingMessage: 'Loading...',
            child: Stack(
              children: [
                PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  children: _pages,
                ),
                // FinBot Widget - positioned based on current page
                Positioned(
                  right: 16,
                  bottom: 100,
                  child: AnimatedBuilder(
                    animation: _fabAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _fabAnimation.value,
                        child: FinBotWidget(
                          message: _getFinBotMessage(),
                          size: 70,
                          isAnimated: true,
                          isFloating: true,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: CustomBottomNavigation(
            currentIndex: _currentIndex,
            onTap: _onTabTapped,
            isDarkMode: themeManager.isDarkMode,
          ),
        );
      },
    );
  }
}