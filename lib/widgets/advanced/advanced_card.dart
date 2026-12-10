import 'package:flutter/material.dart';

import '../../core/theme/advanced_premium_theme.dart';

enum AdvancedCardVariant { glass, gradient, neon, solid }

/// Advanced premium card with multiple pro-max variants.
///
/// - glass: translucent frosted surface with white hairline border
/// - gradient: jewel-tone gradient fill with inner glow
/// - neon: dark card with colored neon glow border
///   solid: deep surface color with subtle shadow
class AdvancedCard extends StatelessWidget {
  const AdvancedCard({
    super.key,
    required this.child,
    this.variant = AdvancedCardVariant.glass,
    this.gradientIndex = 0,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = AdvancedPremiumTheme.radiusLg,
    this.elevation = true,
    this.onTap,
    this.pressScale = 0.96,
  });

  final Widget child;
  final AdvancedCardVariant variant;
  final int gradientIndex;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool elevation;
  final VoidCallback? onTap;
  final double pressScale;

  GradientPair get _pair {
    final i = gradientIndex % AdvancedPremiumTheme.gradients.length;
    return AdvancedPremiumTheme.gradients[i];
  }

  @override
  Widget build(BuildContext context) {
    Decoration decoration;
    switch (variant) {
      case AdvancedCardVariant.glass:
        decoration = AdvancedPremiumTheme.glassDecoration(
          color: AdvancedPremiumTheme.surface.withOpacity(0.5),
          radius: borderRadius,
          border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
          boxShadow: elevation ? AdvancedPremiumTheme.shadowRaised : null,
        );
        break;
      case AdvancedCardVariant.gradient:
        decoration = BoxDecoration(
          gradient: AdvancedPremiumTheme.gradient(_pair.start, _pair.end),
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: elevation ? AdvancedPremiumTheme.shadowGlow(_pair.start) : null,
        );
        break;
      case AdvancedCardVariant.neon:
        decoration = BoxDecoration(
          color: AdvancedPremiumTheme.card,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: _pair.start.withOpacity(0.5), width: 1.5),
          boxShadow: [
            ...AdvancedPremiumTheme.shadowRaised,
            BoxShadow(
              color: _pair.start.withOpacity(0.35),
              blurRadius: 24,
              offset: Offset.zero,
              spreadRadius: 1,
            ),
          ],
        );
        break;
      case AdvancedCardVariant.solid:
        decoration = BoxDecoration(
          color: AdvancedPremiumTheme.card,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: elevation ? AdvancedPremiumTheme.shadowRaised : null,
        );
        break;
    }

    final base = DecoratedBox(
      decoration: decoration,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: padding == EdgeInsets.zero ? child : Padding(padding: padding, child: child),
      ),
    );

    if (onTap == null) return SizedBox(width: width, height: height, child: base);

    return GestureDetector(
      onTapDown: (_) {},
      onTapUp: (_) {},
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        width: width,
        height: height,
        transform: Matrix4.diagonal3Values(pressScale, pressScale, 1.0),
        child: base,
      ),
    );
  }
}

/// Premium stat card: big value, label, trend, icon — with gradient glow.
class AdvancedStatCard extends StatelessWidget {
  const AdvancedStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.gradientIndex = 0,
    this.trend,
    this.onTap,
    this.width = 200,
  });

  final String title;
  final String value;
  final IconData icon;
  final int gradientIndex;
  final String? trend;
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final pair = AdvancedPremiumTheme.gradients[gradientIndex % AdvancedPremiumTheme.gradients.length];

    final card = AdvancedCard(
      variant: AdvancedCardVariant.glass,
      width: width,
      padding: const EdgeInsets.all(22),
      borderRadius: AdvancedPremiumTheme.radiusXl,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              gradient: AdvancedPremiumTheme.gradient(pair.start, pair.end),
              borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusSm),
              boxShadow: AdvancedPremiumTheme.shadowGlow(pair.start),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 20),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              color: AdvancedPremiumTheme.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          if (trend != null) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    trend!.startsWith('+') ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  trend!,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );

    return SizedBox(width: width, child: card);
  }
}

/// Premium section header with gradient underline accent.
class AdvancedSectionHeader extends StatelessWidget {
  const AdvancedSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.gradientIndex = 0,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final int gradientIndex;

  @override
  Widget build(BuildContext context) {
    final pair = AdvancedPremiumTheme.gradients[gradientIndex % AdvancedPremiumTheme.gradients.length];

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 20,
                    decoration: BoxDecoration(
                      gradient: AdvancedPremiumTheme.gradient(pair.start, pair.end),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.4,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  style: TextStyle(
                    color: AdvancedPremiumTheme.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
