import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/auth_service.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _checkAuth();
  }

  void _checkAuth() {
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final authState = ref.read(authServiceProvider);
      // Navigation is intentionally left to the caller/router so this splash
      // remains a pure UI widget. The previous code had commented-out routes.
      if (authState.currentUser != null) {
        // Navigator.pushReplacement(context, PremiumPageTransition(...));
      } else {
        // Navigator.pushReplacement(context, PremiumPageTransition(...));
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFD),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated logo with gentle pulse + entry animation.
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: child,
                );
              },
              child: const Icon(
                Icons.restaurant_menu,
                size: 96,
                color: Color(0xFF10B981),
              ),
            )
                .animate()
                .fadeIn(duration: 700.ms)
                .scale(begin: const Offset(0.6, 0.6), curve: Curves.easeOutBack),

            const SizedBox(height: 24),

            Text(
              'RestoManager',
              style: const TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 34,
                fontWeight: FontWeight.w900,
                letterSpacing: -1.0,
              ),
            )
                .animate()
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.3, duration: 700.ms, curve: Curves.easeOutCubic),

            const SizedBox(height: 8),

            Text(
              'Your 100% Free Restaurant Management System',
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 15,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.4,
              ),
            )
                .animate()
                .fadeIn(duration: 700.ms)
                .slideY(begin: 0.3, duration: 800.ms, delay: 150.ms, curve: Curves.easeOutCubic),

            const SizedBox(height: 36),

            // Premium loading indicator.
            Container(
              width: 40,
              height: 40,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF10B981).withOpacity(0.35)),
              ),
              child: const CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation(Color(0xFF10B981)),
              ),
            )
                .animate()
                .fadeIn(duration: 700.ms, delay: 250.ms)
                .scale(begin: const Offset(0.8, 0.8)),
          ],
        ),
      ),
    );
  }
}
