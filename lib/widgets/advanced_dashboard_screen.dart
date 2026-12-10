import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/advanced_card.dart';
import '../../widgets/advanced/glass_and_background.dart';

class AdvancedDashboardScreen extends ConsumerWidget {
  const AdvancedDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AdvancedPremiumTheme.background,
      body: AnimatedMeshBackground(
        child: Column(
          children: [
            // Premium header bar
            _buildHeader(),

            const SizedBox(height: 24),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome header
                    AdvancedSectionHeader(
                      title: 'Welcome back, Admin',
                      subtitle: "Here's what's happening in your restaurant today.",
                      gradientIndex: 0,
                    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.25, duration: 600.ms),

                    const SizedBox(height: 26),

                    // Stat cards row — staggered entry
                    _buildStatsRow().animate().fadeIn(duration: 700.ms, delay: 80.ms),

                    const SizedBox(height: 30),

                    // Quick actions grid
                    AdvancedSectionHeader(
                      title: 'Quick Actions',
                      subtitle: 'Tap any card to open a pro feature.',
                      gradientIndex: 2,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 180.ms)
                        .slideY(begin: 0.25, duration: 600.ms, delay: 180.ms),

                    const SizedBox(height: 16),

                    _buildActionsGrid()
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 260.ms)
                        .slideY(begin: 0.3, duration: 700.ms, delay: 260.ms),

                    const SizedBox(height: 30),

                    // Recent activity preview
                    AdvancedSectionHeader(
                      title: 'Recent Activity',
                      subtitle: 'Latest orders and table changes.',
                      gradientIndex: 4,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 340.ms)
                        .slideY(begin: 0.25, duration: 600.ms, delay: 340.ms),

                    const SizedBox(height: 16),

                    _buildActivityList()
                        .animate()
                        .fadeIn(duration: 700.ms, delay: 420.ms)
                        .slideY(begin: 0.3, duration: 700.ms, delay: 420.ms),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildNavBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 44, 24, 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AdvancedPremiumTheme.gradient(
                AdvancedPremiumTheme.emeraldStart,
                AdvancedPremiumTheme.emeraldEnd,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: AdvancedPremiumTheme.shadowGlow(AdvancedPremiumTheme.emeraldStart),
            ),
            child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Restaurant Dashboard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Premium Pro Max Edition',
                  style: TextStyle(
                    color: AdvancedPremiumTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              AdvancedButton(
                onPressed: () {},
                variant: GradientButtonVariant.outline,
                gradientIndex: 1,
                height: 40,
                width: 40,
                child: const Icon(Icons.notifications_none, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              AdvancedButton(
                onPressed: () {},
                variant: GradientButtonVariant.gradient,
                gradientIndex: 0,
                height: 40,
                width: 40,
                child: const Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: List.generate(4, (i) {
        final data = [
          {'title': 'Total Tables', 'value': '30', 'icon': Icons.table_view, 'idx': 0, 'trend': '+2 this month'},
          {'title': 'Occupied', 'value': '12', 'icon': Icons.people, 'idx': 1, 'trend': '-3 vs yesterday'},
          {'title': 'Today Orders', 'value': '45', 'icon': Icons.receipt, 'idx': 2, 'trend': '+12% vs last week'},
          {'title': 'Revenue', 'value': '₹12,450', 'icon': Icons.attach_money, 'idx': 3, 'trend': '+8% vs last week'},
        ][i];
        return AdvancedStatCard(
          title: data['title'] as String,
          value: data['value'] as String,
          icon: data['icon'] as IconData,
          gradientIndex: data['idx'] as int,
          trend: data['trend'] as String,
          onTap: () {},
        );
      }),
    );
  }

  Widget _buildActionsGrid() {
    final actions = [
      {'label': 'Add Menu Item', 'icon': Icons.add_circle, 'idx': 0},
      {'label': 'Manage Staff', 'icon': Icons.people_alt, 'idx': 1},
      {'label': 'Printer Setup', 'icon': Icons.print, 'idx': 2},
      {'label': 'View Reports', 'icon': Icons.bar_chart, 'idx': 3},
      {'label': 'Table Floor', 'icon': Icons.table_restaurant, 'idx': 4},
      {'label': 'Payment Setup', 'icon': Icons.payment, 'idx': 5},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.62,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: actions.length,
      itemBuilder: (context, i) {
        final a = actions[i];
        return AdvancedCard(
          variant: AdvancedCardVariant.glass,
          padding: const EdgeInsets.all(20),
          borderRadius: AdvancedPremiumTheme.radiusXl,
          onTap: () {},
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: AdvancedPremiumTheme.gradients[a['idx'] as int % 6]
                      .toGradient(),
                  borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusMd),
                  boxShadow: AdvancedPremiumTheme.shadowGlow(
                    AdvancedPremiumTheme.gradients[a['idx'] as int % 6].start,
                  ),
                ),
                child: Icon(a['icon'] as IconData, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  a['label'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActivityList() {
    final activities = [
      {'who': 'Sarah M.', 'action': 'placed order', 'time': '2 min ago', 'idx': 0},
      {'who': 'Table #7', 'action': 'marked billed', 'time': '15 min ago', 'idx': 1},
      {'who': 'James K.', 'action': 'reserved table', 'time': '1 hour ago', 'idx': 2},
      {'who': 'Table #12', 'action': 'requested bill', 'time': '3 hours ago', 'idx': 3},
    ];

    return Column(
      children: activities.map((a) {
        return GlassContainer(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          borderRadius: AdvancedPremiumTheme.radiusMd,
          opacity: 0.35,
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  gradient: AdvancedPremiumTheme.gradients[a['idx'] as int % 6]
                      .toGradient(),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(
                            text: a['who'] as String,
                            style: TextStyle(color: AdvancedPremiumTheme.emeraldStart),
                          ),
                          const TextSpan(text: ' '),
                          TextSpan(text: a['action'] as String),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      a['time'] as String,
                      style: TextStyle(
                        color: AdvancedPremiumTheme.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '✓',
                style: TextStyle(
                  color: AdvancedPremiumTheme.emeraldStart.withOpacity(0.8),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNavBar() {
    return Container(
      margin: const EdgeInsets.all(20),
      height: 64,
      decoration: AdvancedPremiumTheme.glassDecoration(
        radius: AdvancedPremiumTheme.radiusFull,
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.dashboard, 'Dashboard', true, 0),
          _navItem(Icons.table_view, 'Tables', false, 1),
          _navItem(Icons.receipt, 'Orders', false, 2),
          _navItem(Icons.settings, 'Settings', false, 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active, int idx) {
    return GestureDetector(
      onTap: () {},
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 70,
        decoration: active
            ? BoxDecoration(
                gradient: AdvancedPremiumTheme.gradients[idx % 6].toGradient(),
                borderRadius: BorderRadius.circular(20),
                boxShadow: AdvancedPremiumTheme.shadowGlow(
                  AdvancedPremiumTheme.gradients[idx % 6].start,
                ),
              )
            : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: active ? Colors.white : AdvancedPremiumTheme.textMuted,
              size: 22,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : AdvancedPremiumTheme.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Extension to convert GradientPair to LinearGradient for convenience.
extension GradientPairX on GradientPair {
  LinearGradient toGradient() => AdvancedPremiumTheme.gradient(start, end);
}
