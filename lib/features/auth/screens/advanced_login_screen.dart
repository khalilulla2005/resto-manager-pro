import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/glass_and_background.dart';
import '../../widgets/advanced/advanced_card.dart';

class AdvancedLoginScreen extends ConsumerWidget {
  const AdvancedLoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AdvancedPremiumTheme.backgroundDeep,
      body: AnimatedMeshBackground(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),
                // App brand
                Column(
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        gradient: AdvancedPremiumTheme.gradient(
                          AdvancedPremiumTheme.indigoStart,
                          AdvancedPremiumTheme.indigoEnd,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AdvancedPremiumTheme.shadowGlow(
                          AdvancedPremiumTheme.indigoStart,
                        ),
                      ),
                      child: const Icon(Icons.restaurant_menu, size: 38, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'RestoManager',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in to your restaurant',
                      style: TextStyle(
                        color: AdvancedPremiumTheme.textSecondary,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.4, duration: 600.ms),

                const SizedBox(height: 40),

                // Glass login card
                GlassContainer(
                  width: 360,
                  padding: const EdgeInsets.all(32),
                  borderRadius: AdvancedPremiumTheme.radiusXl,
                  opacity: 0.5,
                  child: Column(
                    children: [
                      // Email input
                      AdvancedInput(
                        label: 'Email',
                        hint: 'admin@restaurant.com',
                        prefixIcon: Icons.email,
                        gradientIndex: 1,
                      ),
                      const SizedBox(height: 20),

                      // Password input
                      AdvancedInput(
                        label: 'Password',
                        hint: '••••••••',
                        prefixIcon: Icons.lock,
                        obscureText: true,
                        gradientIndex: 2,
                      ),
                      const SizedBox(height: 12),

                      // Forgot password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'Forgot password?',
                            style: TextStyle(
                              color: AdvancedPremiumTheme.indigoStart.withOpacity(0.9),
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Primary gradient button
                      AdvancedTextButton(
                        onPressed: () {},
                        text: 'Sign In',
                        variant: GradientButtonVariant.gradient,
                        gradientIndex: 1,
                        height: 56,
                      ),
                      const SizedBox(height: 16),

                      // Glass outline button
                      AdvancedTextButton(
                        onPressed: () {},
                        text: 'Continue as Guest',
                        variant: GradientButtonVariant.outline,
                        gradientIndex: 0,
                        height: 52,
                        color: AdvancedPremiumTheme.surface,
                      ),

                      const SizedBox(height: 26),

                      // Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.white.withOpacity(0.15))),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'OR',
                              style: TextStyle(
                                color: AdvancedPremiumTheme.textMuted,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.white.withOpacity(0.15))),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Social buttons
                      _SocialButton(
                        icon: Icons.g_mobiledata,
                        label: 'Continue with Google',
                        gradientIndex: 3,
                      ),
                      const SizedBox(height: 12),
                      _SocialButton(
                        icon: Icons.apple,
                        label: 'Continue with Apple',
                        gradientIndex: 4,
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(duration: 700.ms, delay: 100.ms)
                    .scale(begin: const Offset(0.9, 0.9), curve: Curves.easeOutBack),

                const SizedBox(height: 30),

                // Sign up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(color: AdvancedPremiumTheme.textMuted, fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Create account',
                        style: TextStyle(
                          color: AdvancedPremiumTheme.emeraldStart,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.label, required this.gradientIndex});

  final IconData icon;
  final String label;
  final int gradientIndex;

  @override
  Widget build(BuildContext context) {
    return AdvancedButton(
      onPressed: () {},
      variant: GradientButtonVariant.glass,
      gradientIndex: gradientIndex,
      height: 52,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
