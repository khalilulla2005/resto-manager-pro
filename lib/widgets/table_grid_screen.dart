import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'lucide_icons.dart';
import 'premium/premium_button.dart';
import 'premium/premium_card.dart';
import '../../core/theme/premium_theme.dart';

enum TableStatus { available, occupied, billed }

class TableGridScreen extends ConsumerWidget {
  const TableGridScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ShadScaffold(
      appBar: ShadAppBar(
        title: const Text('Table Status'),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ShadBadge(
            content: const Text('30'),
            variant: ShadBadgeVariant.secondary,
            child: const Icon(LucideIcons.tables2),
          ),
        ),
        actions: [
          PremiumButton(
            onPressed: () {},
            color: Colors.transparent,
            textColor: PremiumTheme.textSecondary,
            height: 40,
            width: 40,
            child: const Icon(LucideIcons.refreshCw, size: 20),
          ),
          const SizedBox(width: 12),
          PremiumButton(
            onPressed: () {},
            color: Colors.transparent,
            textColor: PremiumTheme.textSecondary,
            height: 40,
            width: 40,
            child: const Icon(LucideIcons.search, size: 20),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PremiumSectionHeader(
              title: 'Floor Plan',
              subtitle: 'Tap a table to open its order.',
              trailing: PremiumTextButton(
                onPressed: () {},
                text: 'Edit Layout',
                color: PremiumTheme.secondary,
                fontSize: 13,
                height: 36,
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms)
                .slideY(begin: 0.2, duration: 600.ms),

            const SizedBox(height: 22),

            // Status legend
            Wrap(
              spacing: 20,
              runSpacing: 10,
              children: const [
                _PremiumLegendItem(label: 'Available', color: PremiumTheme.primary),
                _PremiumLegendItem(label: 'Occupied', color: PremiumTheme.secondary),
                _PremiumLegendItem(label: 'Billed', color: PremiumTheme.accentAmber),
              ],
            )
                .animate()
                .fadeIn(duration: 600.ms, delay: 80.ms)
                .slideY(begin: 0.2, duration: 600.ms, delay: 80.ms),

            const SizedBox(height: 26),

            // Table grid — staggered fade/scale entry + 3D press cards
            Expanded(
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  childAspectRatio: 1,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: 30,
                itemBuilder: (context, index) {
                  final tableNumber = index + 1;
                  return _PremiumTableCard(
                    tableNumber: tableNumber,
                  ).animate()
                      .fadeIn(duration: 450.ms)
                      .delay((index * 40).ms)
                      .scale(begin: const Offset(0.88, 0.88), curve: Curves.easeOutBack);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumLegendItem extends StatelessWidget {
  const _PremiumLegendItem({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: color.withOpacity(0.45), blurRadius: 8, spreadRadius: 1),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: PremiumTheme.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PremiumTableCard extends StatelessWidget {
  const _PremiumTableCard({required this.tableNumber});

  final int tableNumber;

  @override
  Widget build(BuildContext context) {
    final status = TableStatus.values[tableNumber % 3];
    final statusTexts = const ['Available', 'Occupied', 'Billed'];
    final statusColors = [
      PremiumTheme.primary,
      PremiumTheme.secondary,
      PremiumTheme.accentAmber,
    ];
    final statusColor = statusColors[status.index];
    final statusText = statusTexts[status.index];

    return GestureDetector(
      onTapDown: (_) {},
      onTapUp: (_) {},
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => ShadDialog.alert(
            title: Text('Table $tableNumber'),
            description: Text('Status: $statusText'),
            actions: [
              PremiumTextButton(
                onPressed: () => Navigator.pop(context),
                text: 'Close',
                color: PremiumTheme.primary,
              ),
            ],
          ),
        );
      },
      child: PremiumCard(
        padding: const EdgeInsets.all(14),
        borderRadius: PremiumTheme.radiusLg,
        gradientBorder: Border.all(
          color: statusColor.withOpacity(0.35),
          width: 1.5,
        ),
        elevation: PremiumTheme.shadowCard,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.14),
                borderRadius: BorderRadius.circular(PremiumTheme.radiusSm),
                border: Border.all(color: statusColor.withOpacity(0.5), width: 1.5),
              ),
              child: Icon(
                status == TableStatus.available
                    ? LucideIcons.chair
                    : status == TableStatus.occupied
                        ? LucideIcons.user
                        : LucideIcons.receipt,
                color: statusColor,
                size: 15,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '#$tableNumber',
              style: const TextStyle(
                color: PremiumTheme.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              statusText,
              style: TextStyle(
                color: statusColor,
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
