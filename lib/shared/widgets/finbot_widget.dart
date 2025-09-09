import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class FinBotWidget extends StatefulWidget {
  final String message;
  final bool showBubble;
  final VoidCallback? onTap;
  final double size;
  final bool isAnimated;
  final bool isFloating;
  final Duration floatingDuration;

  const FinBotWidget({
    super.key,
    required this.message,
    this.showBubble = true,
    this.onTap,
    this.size = 80,
    this.isAnimated = true,
    this.isFloating = true,
    this.floatingDuration = const Duration(seconds: 3),
  });

  @override
  State<FinBotWidget> createState() => _FinBotWidgetState();
}

class _FinBotWidgetState extends State<FinBotWidget>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _bubbleController;
  late AnimationController _floatingController;
  late AnimationController _glowController;
  late Animation<double> _bounceAnimation;
  late Animation<double> _bubbleAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _bubbleController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _floatingController = AnimationController(
      duration: widget.floatingDuration,
      vsync: this,
    );

    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticOut,
    ));

    _bubbleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _bubbleController,
      curve: Curves.easeOut,
    ));

    _floatingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _floatingController,
      curve: Curves.easeInOut,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    if (widget.isAnimated) {
      _bounceController.forward();
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _bubbleController.forward();
        }
      });
    } else {
      _bounceController.value = 1.0;
      _bubbleController.value = 1.0;
    }

    if (widget.isFloating) {
      _floatingController.repeat(reverse: true);
      _glowController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _bubbleController.dispose();
    _floatingController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Speech bubble
        if (widget.showBubble)
          Positioned(
            right: widget.size + 10,
            top: 0,
            child: AnimatedBuilder(
              animation: _bubbleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _bubbleAnimation.value,
                  child: Opacity(
                    opacity: _bubbleAnimation.value,
                    child: Container(
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.6,
                      ),
                      padding: const EdgeInsets.all(12),
                     
                      child: Text(
                        widget.message,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

        // Robot image with floating and glow animations
        AnimatedBuilder(
          animation: Listenable.merge([_bounceAnimation, _floatingAnimation, _glowAnimation]),
          builder: (context, child) {
            final floatingOffset = widget.isFloating 
                ? Offset(0, 5 * _floatingAnimation.value)
                : Offset.zero;
            
            return Transform.translate(
              offset: floatingOffset,
              child: Transform.scale(
                scale: _bounceAnimation.value,
                child: GestureDetector(
                  onTap: widget.onTap,
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primary.withOpacity(0.2 + 0.1 * _glowAnimation.value),
                                  blurRadius: 8 + 4 * _glowAnimation.value,
                                  spreadRadius: 1 + 2 * _glowAnimation.value,
                                ),
                                if (widget.isFloating)
                                  BoxShadow(
                                    color: AppTheme.primary.withOpacity(0.05),
                                    blurRadius: 15,
                                    spreadRadius: 3,
                                  ),
                              ],
                            ),
                    child: ClipOval(
                      child: Image.asset(
                        'images/robot.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: AppTheme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.smart_toy,
                                      color: AppTheme.white,
                                      size: 40,
                                    ),
                                  );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
