import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'lucide_icons.dart';
import 'premium/premium_button.dart';
import 'premium/premium_card.dart';
import '../../core/theme/premium_theme.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ShadScaffold(
      appBar: ShadAppBar(
        title: const Text('Restaurant Dashboard'),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ShadBadge(
            content: const Text('Admin'),
            variant: ShadBadgeVariant.green,
            child: const Icon(LucideIcons.restaurantMenu),
          ),
        ),
        actions: [
          PremiumButton(
            onPressed: () {},
            color: Colors.transparent,
            textColor: PremiumTheme.textSecondary,
            height: 40,
            width: 40,
            child: const Icon(LucideIcons.bell, size: 20),
          ),
          const SizedBox(width: 12),
          PremiumButton(
            onPressed: () {},
            color: Colors.transparent,
            textColor: PremiumTheme.textSecondary,
            height: 40,
            width: 40,
            child: const Icon(LucideIcons.user, size: 20),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            PremiumSectionHeader(
              title: 'Welcome back, Admin!',
              subtitle: "Here's what's happening in your restaurant today.",
            )
                .animate()
                .fadeIn(duration: 600.ms)
                .slideY(begin: 0.2, duration: 600.ms),

            const SizedBox(height: 26),

            // Stats Cards — staggered entry + 3D press feel
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: const [
                PremiumStatCard(
                  title: 'Total Tables',
                  value: '30',
                  icon: LucideIcons.chair,
                  accentColor: PremiumTheme.primary,
                  trend: '+2 this month',
                ),
                PremiumStatCard(
                  title: 'Occupied',
                  value: '12',
                  icon: LucideIcons.tables2,
                  accentColor: PremiumTheme.secondary,
                  trend: '-3 vs yesterday',
                ),
                PremiumStatCard(
                  title: 'Today Orders',
                  value: '45',
                  icon: LucideIcons.receipt,
                  accentColor: PremiumTheme.accentAmber,
                  trend: '+12% vs last week',
                ),
                PremiumStatCard(
                  title: 'Revenue',
                  value: '₹12,450',
                  icon: LucideIcons.creditCard,
                  accentColor: PremiumTheme.accentRose,
                  trend: '+8% vs last week',
                ),
              ],
            ).animate().fadeIn(duration: 600.ms).delay(200.ms).shake(duration: 1200.ms),

            const SizedBox(height: 30),

            // Quick Actions
            PremiumSectionHeader(
              title: 'Quick Actions',
              subtitle: 'Tap any card to open a feature.',
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 100.ms)
                .slideY(begin: 0.2, duration: 600.ms, delay: 100.ms),

            const SizedBox(height: 16),

            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: const [
                PremiumActionTile(icon: LucideIcons.plusCircle, label: 'Add Menu Item'),
                PremiumActionTile(icon: LucideIcons.users, label: 'Manage Staff'),
                PremiumActionTile(icon: LucideIcons.settings, label: 'Printer Setup'),
                PremiumActionTile(icon: LucideIcons.barChart3, label: 'View Reports'),
              ],
            ).animate().fadeIn(duration: 600.ms, delay: 200.ms).slideY(
                  begin: 0.25,
                  duration: 700.ms,
                  delay: 200.ms,
                  curve: Curves.easeOutCubic,
                ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        child: ShadTabBar(
          items: const [
            ShadTabBarElement(icon: LucideIcons.dashboard, label: 'Dashboard'),
            ShadTabBarElement(icon: LucideIcons.tables2, label: 'Tables'),
            ShadTabBarElement(icon: LucideIcons.receipt, label: 'Orders'),
            ShadTabBarElement(icon: LucideIcons.settings, label: 'Settings'),
          ],
        ),
      ),
    );
  }
}

/// A premium quick-action tile with a working press animation.
class PremiumActionTile extends StatelessWidget {
  const PremiumActionTile({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => ShadDialog.alert(
            title: Text(label),
            description: const Text('Feature coming soon!'),
            actions: [
              PremiumTextButton(
                onPressed: () => Navigator.pop(context),
                text: 'OK',
                color: PremiumTheme.primary,
              ),
            ],
          ),
        );
      },
      child: SizedBox(
        width: 150,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: PremiumTheme.card,
            borderRadius: BorderRadius.circular(PremiumTheme.radiusXl),
            border: Border.all(color: PremiumTheme.borderLight, width: 1.5),
            boxShadow: PremiumTheme.shadowSoft,
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: PremiumTheme.primary.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(PremiumTheme.radiusMd),
                  ),
                  child: Icon(icon, color: PremiumTheme.primary, size: 22),
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: PremiumTheme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
