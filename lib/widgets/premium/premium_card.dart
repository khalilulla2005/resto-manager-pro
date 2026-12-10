import 'package:flutter/material.dart';

import '../../core/theme/premium_theme.dart';

/// A premium 3D card / frame with tactile depth and a working press animation.
///
/// Visual design:
/// - Pure white fill on a near-white background so it pops.
/// - Layered shadow (soft drop + inner top-left highlight) gives a bevelled,
///   "pro max" raised-plastic look.
/// - Optional gradient border for a jewel accent edge.
/// - When [onTap] is provided, tapping scales the card down and collapses the
///   shadow (looks like a physical button being pressed), then fires [onTap].
class PremiumCard extends StatefulWidget {
  const PremiumCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = PremiumTheme.radiusLg,
    this.color = PremiumTheme.card,
    this.gradientBorder,
    this.elevation = PremiumTheme.shadowCard,
    this.onTap,
    this.animateOnTap = true,
  });

  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color color;
  final BoxBorder? gradientBorder;
  final List<BoxShadow> elevation;
  final VoidCallback? onTap;
  final bool animateOnTap;

  @override
  State<PremiumCard> createState() => _PremiumCardState();
}

class _PremiumCardState extends State<PremiumCard> {
  bool _pressed = false;

  void _onTapDown(TapDownDetails details) {
    if (widget.onTap == null || !widget.animateOnTap) return;
    setState(() => _pressed = true);
  }

  void _onTapUp(TapUpDetails details) {
    if (!mounted) return;
    setState(() => _pressed = false);
    if (widget.onTap != null) widget.onTap!();
  }

  void _onTapCancel() {
    if (!mounted || !widget.animateOnTap) return;
    setState(() => _pressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final box = DecoratedBox(
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: widget.gradientBorder,
        boxShadow: _pressed ? PremiumTheme.shadowPressed : widget.elevation,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: widget.padding == EdgeInsets.zero
            ? widget.child
            : Padding(padding: widget.padding, child: widget.child),
      ),
    );

    if (widget.onTap == null) return box;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        transform: _pressed
            ? Matrix4.diagonal3Values(0.96, 0.96, 1.0)
            : Matrix4.identity(),
        child: box,
      ),
    );
  }
}

/// A premium stat card with a coloured accent icon, big value and label.
///
/// Designed for dashboards. Uses a subtle gradient shadow and a thin coloured
/// top border to look like a premium finance card.
class PremiumStatCard extends StatelessWidget {
  const PremiumStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.accentColor,
    this.trend,
    this.onTap,
    this.width = 170,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color accentColor;
  final String? trend; // e.g. "+12% vs last week"
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final accentBorder = Border.all(color: accentColor.withOpacity(0.35), width: 1.5);

    final card = PremiumCard(
      width: width,
      padding: const EdgeInsets.all(20),
      borderRadius: PremiumTheme.radiusXl,
      gradientBorder: accentBorder,
      elevation: [
        ...PremiumTheme.shadowCard,
        BoxShadow(
          color: accentColor.withOpacity(0.18),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(PremiumTheme.radiusSm),
            ),
            child: Icon(icon, color: accentColor, size: 20),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              color: PremiumTheme.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: PremiumTheme.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
          if (trend != null) ...[
            const SizedBox(height: 6),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  (trend!.startsWith('+') ? Icons.arrow_drop_up : Icons.arrow_drop_down),
                  size: 12,
                  color: PremiumTheme.success,
                ),
                const SizedBox(width: 4),
                Text(
                  trend!,
                  style: TextStyle(
                    color: PremiumTheme.success,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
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

/// A slim divider row used between premium sections.
class PremiumSectionHeader extends StatelessWidget {
  const PremiumSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: PremiumTheme.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: TextStyle(
                    color: PremiumTheme.textMuted,
                    fontSize: 12.5,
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
