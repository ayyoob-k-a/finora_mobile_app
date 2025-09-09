import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/animated_button.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../auth/presentation/pages/login_screen.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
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
                        'Profile',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          color: AppTheme.gray900,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate()
                          .slideX(begin: -0.3, end: 0)
                          .fadeIn(duration: const Duration(milliseconds: 600)),
                      
                      Text(
                        'Manage your account settings',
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
                      Icons.settings,
                      color: AppTheme.white,
                    ),
                  ).animate(delay: const Duration(milliseconds: 400))
                      .scale(duration: const Duration(milliseconds: 600))
                      .fadeIn(duration: const Duration(milliseconds: 600)),
                ],
              ),
              
              const SizedBox(height: 30),
              
              // User Profile Card
              _buildUserProfileCard(),
              
              const SizedBox(height: 30),
              
              // CIBIL Score Section
              _buildCIBILScoreSection(),
              
              const SizedBox(height: 30),
              
              // Settings Menu
              _buildSettingsMenu(),
              
              const SizedBox(height: 30),
              
              // Logout Button
              _buildLogoutButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserProfileCard() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String userName = 'User';
        String userEmail = 'user@example.com';
        
        if (state is AuthSuccess) {
          userName = state.user.name;
          userEmail = state.user.email;
        }
        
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
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppTheme.white,
                child: Text(
                  userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ).animate(delay: const Duration(milliseconds: 600))
                  .scale(duration: const Duration(milliseconds: 800))
                  .fadeIn(duration: const Duration(milliseconds: 600)),
              
              const SizedBox(height: 16),
              
              Text(
                userName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppTheme.white,
                  fontWeight: FontWeight.bold,
                ),
              ).animate(delay: const Duration(milliseconds: 800))
                  .slideY(begin: 0.3, end: 0)
                  .fadeIn(duration: const Duration(milliseconds: 600)),
              
              const SizedBox(height: 4),
              
              Text(
                userEmail,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.white.withOpacity(0.9),
                ),
              ).animate(delay: const Duration(milliseconds: 1000))
                  .slideY(begin: 0.3, end: 0)
                  .fadeIn(duration: const Duration(milliseconds: 600)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCIBILScoreSection() {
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
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.assessment,
                  color: AppTheme.success,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'CIBIL Score',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppTheme.gray900,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ).animate(delay: const Duration(milliseconds: 1200))
              .slideX(begin: -0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 20),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Score',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.gray600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '750',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      color: AppTheme.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Status',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.gray600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Good',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppTheme.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ).animate(delay: const Duration(milliseconds: 1400))
              .slideY(begin: 0.3, end: 0)
              .fadeIn(duration: const Duration(milliseconds: 600)),
          
          const SizedBox(height: 20),
          
          AnimatedButton(
            text: 'View Detailed Report',
            onPressed: () {
              // Navigate to CIBIL report
            },
            icon: Icons.arrow_forward,
            backgroundColor: AppTheme.success,
            animationDelay: const Duration(milliseconds: 1600),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsMenu() {
    final menuItems = [
      _MenuItem('Personal Information', Icons.person, AppTheme.primary),
      _MenuItem('Security Settings', Icons.security, AppTheme.success),
      _MenuItem('Notifications', Icons.notifications, Colors.orange),
      _MenuItem('Privacy Policy', Icons.privacy_tip, AppTheme.gray600),
      _MenuItem('Terms of Service', Icons.description, AppTheme.gray600),
      _MenuItem('Help & Support', Icons.help, AppTheme.primary),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppTheme.gray900,
            fontWeight: FontWeight.bold,
          ),
        ).animate(delay: const Duration(milliseconds: 1800))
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
            children: menuItems.asMap().entries.map((entry) {
              int index = entry.key;
              _MenuItem item = entry.value;
              return _buildMenuItem(item, index);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(_MenuItem item, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            item.icon,
            color: item.color,
            size: 20,
          ),
        ),
        title: Text(
          item.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppTheme.gray900,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: AppTheme.gray400,
          size: 16,
        ),
        onTap: () {
          // Handle menu item tap
        },
      ).animate(delay: Duration(milliseconds: 2000 + (index * 100)))
          .slideX(begin: 0.3, end: 0)
          .fadeIn(duration: const Duration(milliseconds: 600)),
    );
  }

  Widget _buildLogoutButton() {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOut) {
          Navigator.of(context).pushAndRemoveUntil(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) => const LoginScreen(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: const Duration(milliseconds: 500),
            ),
            (route) => false,
          );
        }
      },
      child: AnimatedButton(
        text: 'Logout',
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Logout'),
              content: const Text('Are you sure you want to logout?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.read<AuthBloc>().add(LogoutEvent());
                  },
                  child: const Text('Logout'),
                ),
              ],
            ),
          );
        },
        icon: Icons.logout,
        backgroundColor: Colors.red,
        animationDelay: const Duration(milliseconds: 2800),
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final Color color;

  _MenuItem(this.title, this.icon, this.color);
}
