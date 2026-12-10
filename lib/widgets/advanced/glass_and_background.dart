import 'package:flutter/material.dart';

import '../../core/theme/advanced_premium_theme.dart';

/// Glassmorphism container — frosted premium surface.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.borderRadius = AdvancedPremiumTheme.radiusLg,
    this.opacity = 0.45,
    this.borderColor,
    this.blur = 20,
  });

  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double opacity;
  final Color? borderColor;
  final double blur;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(opacity),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: (borderColor ?? Colors.white).withOpacity(0.18),
            width: 1,
          ),
          boxShadow: AdvancedPremiumTheme.shadowRaised,
        ),
        child: child,
      ),
    );
  }
}

/// Animated mesh-gradient background — shifting premium color clouds.
class AnimatedMeshBackground extends StatefulWidget {
  const AnimatedMeshBackground({super.key, this.child, this.speed = 12.0});

  final Widget? child;
  final double speed;

  @override
  State<AnimatedMeshBackground> createState() => _AnimatedMeshBackgroundState();
}

class _AnimatedMeshBackgroundState extends State<AnimatedMeshBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.speed.toInt()),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.3 - t * 0.6, 0.2 - t * 0.4),
              radius: 1.1,
              colors: [
                const Color(0xFF1E293B).withOpacity(0.9),
                const Color(0xFF0F172A).withOpacity(0.95),
                const Color(0xFF020617),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Shifting accent glows behind content
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AdvancedPremiumTheme.indigoStart.withOpacity(0.18 - t * 0.1),
                        AdvancedPremiumTheme.emeraldStart.withOpacity(0.12 - t * 0.08),
                        AdvancedPremiumTheme.roseStart.withOpacity(0.10 - t * 0.06),
                      ],
                      stops: const [0.0, 0.5, 1.0],
                    ),
                  ),
                ),
              ),
              if (widget.child != null) widget.child!,
            ],
          ),
        );
      },
    );
  }
}

/// Shimmer loading effect for premium skeleton states.
class ShimmerLoader extends StatefulWidget {
  const ShimmerLoader({super.key, required this.child, this.duration = const Duration(milliseconds: 1400)});

  final Widget child;
  final Duration duration;

  @override
  State<ShimmerLoader> createState() => _ShimmerLoaderState();
}

class _ShimmerLoaderState extends State<ShimmerLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.5),
              Colors.white.withOpacity(0.15),
            ],
            stops: [t - 0.3, t, t + 0.3],
          ).createShader(bounds),
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

/// Advanced premium input with glow focus, glass fill, and icon.
class AdvancedInput extends StatefulWidget {
  const AdvancedInput({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.readOnly = false,
    this.enabled = true,
    this.onChanged,
    this.onTap,
    this.validator,
    this.maxLines = 1,
    this.autofillHints,
    this.gradientIndex = 0,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final int maxLines;
  final Iterable<String>? autofillHints;
  final int gradientIndex;

  @override
  State<AdvancedInput> createState() => _AdvancedInputState();
}

class _AdvancedInputState extends State<AdvancedInput> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode?.addListener(() {
      if (mounted) setState(() => _focused = widget.focusNode!.hasFocus);
    });
  }

  @override
  void dispose() {
    widget.focusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pair = AdvancedPremiumTheme.gradients[widget.gradientIndex % AdvancedPremiumTheme.gradients.length];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            style: TextStyle(
              color: _focused ? pair.start : AdvancedPremiumTheme.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.4,
            ),
            child: Text(widget.label!),
          ),
          const SizedBox(height: 10),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: widget.enabled
                ? AdvancedPremiumTheme.card
                : AdvancedPremiumTheme.textMuted.withOpacity(0.25),
            borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
            border: Border.all(
              color: !widget.enabled
                  ? AdvancedPremiumTheme.textMuted.withOpacity(0.35)
                  : _focused
                      ? pair.start
                      : AdvancedPremiumTheme.textMuted.withOpacity(0.45),
              width: _focused ? 2 : 1.5,
            ),
            boxShadow: _focused
                ? AdvancedPremiumTheme.shadowGlow(pair.start)
                : const [],
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            obscureText: widget.obscureText,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            maxLines: widget.maxLines,
            autofillHints: widget.autofillHints,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            cursorColor: pair.start,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: TextStyle(
                color: AdvancedPremiumTheme.textMuted.withOpacity(0.7),
                fontSize: 14.5,
                fontWeight: FontWeight.w500,
              ),
              prefixIcon: widget.prefixIcon != null
                  ? Icon(
                      widget.prefixIcon,
                      color: _focused ? pair.start : AdvancedPremiumTheme.textMuted,
                      size: 20,
                    )
                  : null,
              suffixIcon: widget.suffixIcon,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              errorStyle: TextStyle(color: AdvancedPremiumTheme.roseStart, fontSize: 12),
              errorMaxLines: 2,
            ),
            onChanged: widget.onChanged,
            onTap: widget.onTap,
            validator: widget.validator,
          ),
        ),
      ],
    );
  }
}
