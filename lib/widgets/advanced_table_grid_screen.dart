import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/advanced_card.dart';
import '../../widgets/advanced/glass_and_background.dart';

enum TableStatus { available, occupied, billed }

class AdvancedTableGridScreen extends ConsumerWidget {
  const AdvancedTableGridScreen({super.key});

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
                      title: 'Floor Plan',
                      subtitle: '30 tables • Tap any table to open its order.',
                      gradientIndex: 0,
                    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, duration: 600.ms),

                    const SizedBox(height: 22),

                    _buildLegend().animate().fadeIn(duration: 600.ms, delay: 80.ms),

                    const SizedBox(height: 26),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        childAspectRatio: 1,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                      ),
                      itemCount: 30,
                      itemBuilder: (context, index) {
                        final tableNumber = index + 1;
                        return _AdvancedTableCard(tableNumber: tableNumber).animate()
                            .fadeIn(duration: 450.ms)
                            .delay((index * 35).ms)
                            .scale(begin: const Offset(0.88, 0.88), curve: Curves.easeOutBack);
                      },
                    ),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildNavBar(activeIndex: 1),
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
                AdvancedPremiumTheme.indigoStart,
                AdvancedPremiumTheme.indigoEnd,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: AdvancedPremiumTheme.shadowGlow(AdvancedPremiumTheme.indigoStart),
            ),
            child: const Icon(Icons.table_view, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Table Status',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Floor plan & table management',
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
                child: const Icon(Icons.refresh, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              AdvancedButton(
                onPressed: () {},
                variant: GradientButtonVariant.gradient,
                gradientIndex: 2,
                height: 40,
                width: 40,
                child: const Icon(Icons.search, color: Colors.white, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legendItem(AdvancedPremiumTheme.emeraldStart, Icons.check_circle, 'Available'),
        const SizedBox(width: 24),
        _legendItem(AdvancedPremiumTheme.indigoStart, Icons.person, 'Occupied'),
        const SizedBox(width: 24),
        _legendItem(AdvancedPremiumTheme.amberStart, Icons.receipt, 'Billed'),
      ],
    );
  }

  Widget _legendItem(Color color, IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: color.withOpacity(0.18),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.6), width: 1.5),
            boxShadow: AdvancedPremiumTheme.shadowGlow(color),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ],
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

class _AdvancedTableCard extends StatelessWidget {
  const _AdvancedTableCard({required this.tableNumber});

  final int tableNumber;

  @override
  Widget build(BuildContext context) {
    final statuses = [TableStatus.available, TableStatus.occupied, TableStatus.billed];
    final status = statuses[tableNumber % 3];
    final statusData = {
      TableStatus.available: {'label': 'AVAILABLE', 'color': AdvancedPremiumTheme.emeraldStart, 'icon': Icons.chair},
      TableStatus.occupied: {'label': 'OCCUPIED', 'color': AdvancedPremiumTheme.indigoStart, 'icon': Icons.person},
      TableStatus.billed: {'label': 'BILLED', 'color': AdvancedPremiumTheme.amberStart, 'icon': Icons.receipt},
    }[status]!;

    return AdvancedCard(
      variant: AdvancedCardVariant.glass,
      padding: const EdgeInsets.all(16),
      borderRadius: AdvancedPremiumTheme.radiusLg,
      onTap: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: statusData['color'].withOpacity(0.18),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: statusData['color'].withOpacity(0.6), width: 1.5),
              boxShadow: AdvancedPremiumTheme.shadowGlow(statusData['color']),
            ),
            child: Icon(statusData['icon'] as IconData, color: statusData['color'] as Color, size: 16),
          ),
          const SizedBox(height: 10),
          Text(
            '#$tableNumber',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            statusData['label'] as String,
            style: TextStyle(
              color: statusData['color'] as Color,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
