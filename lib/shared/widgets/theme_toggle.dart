import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/theme_manager.dart';
import '../../core/theme/app_theme.dart';

class ThemeToggle extends StatelessWidget {
  final double size;
  final bool showLabel;

  const ThemeToggle({
    super.key,
    this.size = 50,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeManager>(
      builder: (context, themeManager, child) {
        return GestureDetector(
          onTap: () => themeManager.toggleTheme(),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              themeManager.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: themeManager.isDarkMode ? AppTheme.darkWarning : AppTheme.primary,
              size: size * 0.5,
            ),
          ),
        );
      },
    );
  }
}

class AnimatedThemeToggle extends StatefulWidget {
  final double size;
  final bool showLabel;

  const AnimatedThemeToggle({
    super.key,
    this.size = 50,
    this.showLabel = false,
  });

  @override
  State<AnimatedThemeToggle> createState() => _AnimatedThemeToggleState();
}

class _AnimatedThemeToggleState extends State<AnimatedThemeToggle>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _rotationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeManager>(
      builder: (context, themeManager, child) {
        return GestureDetector(
          onTap: () {
            _rotationController.forward().then((_) {
              _rotationController.reverse();
            });
            themeManager.toggleTheme();
          },
          child: AnimatedBuilder(
            animation: _rotationAnimation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _rotationAnimation.value * 2 * 3.14159,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: themeManager.isDarkMode
                          ? [AppTheme.darkAccent, AppTheme.darkSuccess]
                          : [AppTheme.primary, AppTheme.success],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: (themeManager.isDarkMode ? AppTheme.darkAccent : AppTheme.primary)
                            .withOpacity(0.3),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(
                    themeManager.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: AppTheme.white,
                    size: widget.size * 0.5,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
