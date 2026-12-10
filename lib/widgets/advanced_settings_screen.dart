import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/advanced_premium_theme.dart';
import '../../widgets/advanced/advanced_button.dart';
import '../../widgets/advanced/advanced_card.dart';
import '../../widgets/advanced/glass_and_background.dart';

class AdvancedSettingsScreen extends ConsumerWidget {
  const AdvancedSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AdvancedPremiumTheme.background,
      body: AnimatedMeshBackground(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AdvancedSectionHeader(
                      title: 'Preferences',
                      subtitle: 'Customize your RestoManager experience.',
                      gradientIndex: 0,
                    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, duration: 600.ms),

                    const SizedBox(height: 20),

                    ...List.generate(_settingsItems.length, (i) {
                      return _SettingsRow(item: _settingsItems[i], index: i).animate()
                          .fadeIn(duration: 450.ms)
                          .delay((i * 60).ms)
                          .slideY(begin: 0.2, duration: 450.ms, delay: (i * 60).ms);
                    }),

                    const SizedBox(height: 30),

                    AdvancedSectionHeader(
                      title: 'Account',
                      subtitle: 'Profile, security & sign out.',
                      gradientIndex: 4,
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 420.ms)
                        .slideY(begin: 0.2, duration: 600.ms, delay: 420.ms),

                    const SizedBox(height: 20),

                    _SettingsRow(
                      item: {'title': 'Edit Profile', 'subtitle': 'Update name, email & photo', 'icon': Icons.person, 'idx': 6},
                      index: 6,
                    )
                        .animate()
                        .fadeIn(duration: 450.ms, delay: 480.ms)
                        .slideY(begin: 0.2, duration: 450.ms, delay: 480.ms),

                    _SettingsRow(
                      item: {'title': 'Change Password', 'subtitle': 'Update your account password', 'icon': Icons.lock, 'idx': 7},
                      index: 7,
                    )
                        .animate()
                        .fadeIn(duration: 450.ms, delay: 540.ms)
                        .slideY(begin: 0.2, duration: 450.ms, delay: 540.ms),

                    const SizedBox(height: 30),

                    // Sign out button (destructive - rose)
                    GlassContainer(
                      padding: const EdgeInsets.all(22),
                      borderRadius: AdvancedPremiumTheme.radiusXl,
                      opacity: 0.35,
                      child: AdvancedTextButton(
                        onPressed: () {},
                        text: 'Sign Out',
                        variant: GradientButtonVariant.gradient,
                        gradientIndex: 3, // rose
                        height: 56,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 600.ms)
                        .scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOutBack),

                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildNavBar(activeIndex: 3),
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
                AdvancedPremiumTheme.violetStart,
                AdvancedPremiumTheme.violetEnd,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: AdvancedPremiumTheme.shadowGlow(AdvancedPremiumTheme.violetStart),
            ),
            child: const Icon(Icons.settings, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Settings',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Preferences & account',
                  style: TextStyle(
                    color: AdvancedPremiumTheme.textMuted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          AdvancedButton(
            onPressed: () {},
            variant: GradientButtonVariant.outline,
            gradientIndex: 4,
            height: 40,
            width: 40,
            child: const Icon(Icons.info_outline, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  final List<Map<String, dynamic>> _settingsItems = [
    {'title': 'Notifications', 'subtitle': 'Push, email & SMS alerts', 'icon': Icons.notifications_none, 'idx': 0, 'toggle': true},
    {'title': 'Dark Mode', 'subtitle': 'Use dark theme', 'icon': Icons.dark_mode, 'idx': 1, 'toggle': true},
    {'title': 'Sound Effects', 'subtitle': 'Button click & alert sounds', 'icon': Icons.volume_up, 'idx': 2, 'toggle': true},
    {'title': 'Haptics', 'subtitle': 'Vibration feedback on press', 'icon': Icons.vibration, 'idx': 3, 'toggle': true},
    {'title': 'Auto Backup', 'subtitle': 'Daily cloud backup', 'icon': Icons.cloud_done, 'idx': 4, 'toggle': false},
    {'title': 'Language', 'subtitle': 'English • हिन्दी', 'icon': Icons.translate, 'idx': 5, 'toggle': false},
  ];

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

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.item, required this.index});

  final Map<String, dynamic> item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final pair = AdvancedPremiumTheme.gradients[index % AdvancedPremiumTheme.gradients.length];
    final hasToggle = item['toggle'] == true;

    return AdvancedCard(
      variant: AdvancedCardVariant.glass,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      borderRadius: AdvancedPremiumTheme.radiusLg,
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: pair.start.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: pair.start.withOpacity(0.5), width: 1.5),
              boxShadow: AdvancedPremiumTheme.shadowGlow(pair.start),
            ),
            child: Icon(item['icon'] as IconData, color: pair.start, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item['subtitle'] as String,
                  style: TextStyle(
                    color: AdvancedPremiumTheme.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (hasToggle)
            _PremiumToggle(value: item['toggle'] as bool, onChanged: (_) {})
          else
            Icon(Icons.chevron_right, color: AdvancedPremiumTheme.textMuted, size: 20),
        ],
      ),
    );
  }
}

class _PremiumToggle extends StatelessWidget {
  const _PremiumToggle({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 52,
      height: 28,
      decoration: BoxDecoration(
        color: value ? AdvancedPremiumTheme.emeraldStart : AdvancedPremiumTheme.textMuted.withOpacity(0.5),
        borderRadius: BorderRadius.circular(14),
        boxShadow: value ? AdvancedPremiumTheme.shadowGlow(AdvancedPremiumTheme.emeraldStart) : null,
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            left: value ? 24 : 2,
            top: 2,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
