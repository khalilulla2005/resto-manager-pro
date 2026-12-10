import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../services/auth_service.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/glass_and_background.dart';

class AdvancedSplashScreen extends ConsumerStatefulWidget {
  const AdvancedSplashScreen({super.key});

  @override
  ConsumerState<AdvancedSplashScreen> createState() => _AdvancedSplashScreenState();
}

class _AdvancedSplashScreenState extends ConsumerState<AdvancedSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.88, end: 1.12).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _checkAuth();
  }

  void _checkAuth() {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      final authState = ref.read(authServiceProvider);
      // Navigation hook — wire to your login/home route here:
      // if (authState.currentUser != null) { ... } else { ... }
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
      backgroundColor: AdvancedPremiumTheme.backgroundDeep,
      body: AnimatedMeshBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Pulsing premium logo badge
              ScaleTransition(
                scale: _pulse,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    gradient: AdvancedPremiumTheme.gradient(
                      AdvancedPremiumTheme.emeraldStart,
                      AdvancedPremiumTheme.emeraldEnd,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: AdvancedPremiumTheme.shadowGlow(
                      AdvancedPremiumTheme.emeraldStart,
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
                  ),
                  child: const Icon(Icons.restaurant_menu, size: 52, color: Colors.white),
                ),
              ).animate().fadeIn(duration: 700.ms).scale(begin: const Offset(0.5, 0.5)),

              const SizedBox(height: 28),

              Text(
                'RestoManager',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.5,
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .slideY(begin: 0.35, duration: 700.ms, curve: Curves.easeOutCubic),

              const SizedBox(height: 12),

              Text(
                'Pro Premium Edition',
                style: TextStyle(
                  color: AdvancedPremiumTheme.emeraldStart.withOpacity(0.95),
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.0,
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms, delay: 100.ms)
                  .slideY(begin: 0.35, duration: 800.ms, delay: 100.ms),

              const SizedBox(height: 6),

              Text(
                'Your 100% Free Restaurant Management System',
                style: TextStyle(
                  color: AdvancedPremiumTheme.textMuted,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms, delay: 200.ms)
                  .slideY(begin: 0.35, duration: 800.ms, delay: 200.ms),

              const SizedBox(height: 44),

              // Premium shimmer loader
              ShimmerLoader(
                duration: const Duration(milliseconds: 1400),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AdvancedPremiumTheme.card.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.15)),
                  ),
                  child: const CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms, delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}
