import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/advanced_card.dart';
import '../../widgets/advanced/glass_and_background.dart';

class AdvancedOrdersScreen extends ConsumerWidget {
  const AdvancedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AdvancedPremiumTheme.background,
      body: AnimatedMeshBackground(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AdvancedSectionHeader(
                      title: 'Today\'s Orders',
                      subtitle: '45 orders • ₹12,450 collected',
                      gradientIndex: 1,
                    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, duration: 600.ms),

                    const SizedBox(height: 22),

                    // Quick filter chips
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: const [
                        _FilterChip(label: 'All', active: true, gradientIndex: 0),
                        _FilterChip(label: 'Pending', gradientIndex: 1),
                        _FilterChip(label: 'Preparing', gradientIndex: 2),
                        _FilterChip(label: 'Ready', gradientIndex: 3),
                        _FilterChip(label: 'Delivered', gradientIndex: 4),
                        _FilterChip(label: 'Cancelled', gradientIndex: 5),
                      ],
                    ).animate().fadeIn(duration: 600.ms, delay: 80.ms),

                    const SizedBox(height: 26),

                    ...List.generate(6, (i) {
                      final orders = [
                        {'table': '#12', 'customer': 'Sarah M.', 'items': '3 items', 'amount': '₹1,450', 'status': 'Preparing', 'idx': 0},
                        {'table': '#7', 'customer': 'James K.', 'items': '2 items', 'amount': '₹890', 'status': 'Pending', 'idx': 1},
                        {'table': '#3', 'customer': 'Elena R.', 'items': '4 items', 'amount': '₹2,100', 'status': 'Ready', 'idx': 2},
                        {'table': '#18', 'customer': 'Mike T.', 'items': '1 item', 'amount': '₹340', 'status': 'Delivered', 'idx': 3},
                        {'table': '#22', 'customer': 'Anna P.', 'items': '2 items', 'amount': '₹1,020', 'status': 'Pending', 'idx': 4},
                        {'table': '#5', 'customer': 'David L.', 'items': '5 items', 'amount': '₹3,200', 'status': 'Preparing', 'idx': 5},
                      ];
                      return _OrderCard(order: orders[i]).animate()
                          .fadeIn(duration: 450.ms)
                          .delay((i * 60).ms)
                          .slideY(begin: 0.2, duration: 450.ms, delay: (i * 60).ms);
                    }),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildNavBar(activeIndex: 2),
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
                AdvancedPremiumTheme.amberStart,
                AdvancedPremiumTheme.amberEnd,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: AdvancedPremiumTheme.shadowGlow(AdvancedPremiumTheme.amberStart),
            ),
            child: const Icon(Icons.receipt, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Orders',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'KOT, billing & order tracking',
                  style: TextStyle(
                    color: AdvancedPremiumTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          AdvancedTextButton(
            onPressed: () {},
            text: 'New Order',
            variant: GradientButtonVariant.gradient,
            gradientIndex: 1,
            height: 44,
            fontSize: 14,
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar({required int activeIndex}) {
    final items = [
      {'icon': Icons.dashboard, 'label': 'Dashboard', 'idx': 0},
      {'icon': Icons.table_view, 'label': 'Tables', 'idx': 1},
      {'icon': Icons.receipt, 'label': 'Orders', 'idx': 2},
      {'icon': Icons.settings, 'label': 'Settings', 'idx': 3},
    ];

    return Container(
      margin: const EdgeInsets.all(20),
      height: 64,
      decoration: AdvancedPremiumTheme.glassDecoration(
        radius: AdvancedPremiumTheme.radiusFull,
        border: Border.all(color: Colors.white.withOpacity(0.15), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items.map((item) {
          final active = activeIndex == item['idx'] as int;
          return GestureDetector(
            onTap: () {},
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 70,
              decoration: active
                  ? BoxDecoration(
                      gradient: AdvancedPremiumTheme.gradients[item['idx'] as int % 6].toGradient(),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AdvancedPremiumTheme.shadowGlow(
                        AdvancedPremiumTheme.gradients[item['idx'] as int % 6].start,
                      ),
                    )
                  : null,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item['icon'] as IconData,
                    color: active ? Colors.white : AdvancedPremiumTheme.textMuted,
                    size: 22,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['label'] as String,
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
        }).toList(),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, this.active = false, this.gradientIndex = 0});

  final String label;
  final bool active;
  final int gradientIndex;

  @override
  Widget build(BuildContext context) {
    final pair = AdvancedPremiumTheme.gradients[gradientIndex % AdvancedPremiumTheme.gradients.length];
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: active ? AdvancedPremiumTheme.gradient(pair.start, pair.end) : null,
        color: active ? null : AdvancedPremiumTheme.card.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusFull),
        border: Border.all(
          color: active ? pair.start : AdvancedPremiumTheme.textMuted.withOpacity(0.35),
          width: 1.5,
        ),
        boxShadow: active ? AdvancedPremiumTheme.shadowGlow(pair.start) : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : AdvancedPremiumTheme.textSecondary,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final Map<String, dynamic> order;

  Color _statusColor(String s) {
    switch (s) {
      case 'Pending': return AdvancedPremiumTheme.amberStart;
      case 'Preparing': return AdvancedPremiumTheme.indigoStart;
      case 'Ready': return AdvancedPremiumTheme.emeraldStart;
      case 'Delivered': return AdvancedPremiumTheme.emeraldStart;
      case 'Cancelled': return AdvancedPremiumTheme.roseStart;
      default: return AdvancedPremiumTheme.textMuted;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(order['status'] as String);
    return AdvancedCard(
      variant: AdvancedCardVariant.glass,
      padding: const EdgeInsets.all(18),
      borderRadius: AdvancedPremiumTheme.radiusLg,
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withOpacity(0.6), width: 1.5),
              boxShadow: AdvancedPremiumTheme.shadowGlow(color),
            ),
            child: Center(
              child: Text(
                order['table'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        order['customer'] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: color.withOpacity(0.5), width: 1),
                      ),
                      child: Text(
                        order['status'] as String,
                        style: TextStyle(
                          color: color,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ],
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.receipt, size: 16, color: AdvancedPremiumTheme.textMuted),
                    const SizedBox(width: 8),
                    Text(
                      '${order['items']}',
                      style: TextStyle(color: AdvancedPremiumTheme.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 16, color: AdvancedPremiumTheme.textMuted),
                    const SizedBox(width: 8),
                    Text(
                      order['amount'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
