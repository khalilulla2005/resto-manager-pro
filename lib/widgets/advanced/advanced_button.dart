import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

import '../../core/theme/advanced_premium_theme.dart';

/// Advanced pro-max button with every premium press interaction.
///
/// Variants:
/// - [GradientButtonVariant.gradient] — animated multi-color gradient fill
/// - [GradientButtonVariant.glass] — translucent glass with colored border
/// - [GradientButtonVariant.solid] — single rich color
/// - [GradientButtonVariant.outline] — thin border, glow on press
///
/// Press feel:
/// - Rest: raised shadow + optional glow
/// - Press: scale to 0.94, shadow collapses, glow intensifies, color saturates
/// - Release: spring back, haptic + click sound, then onPressed
enum GradientButtonVariant { gradient, glass, solid, outline }

class AdvancedButton extends StatefulWidget {
  const AdvancedButton({
    super.key,
    required this.onPressed,
    this.child,
    this.variant = GradientButtonVariant.gradient,
    this.gradientIndex = 0,
    this.color,
    this.width,
    this.height = 56,
    this.isLoading = false,
    this.isDisabled = false,
    this.enableHaptics = true,
    this.enableSound = true,
    this.soundAsset = 'assets/sounds/click.mp3',
    this.animationDuration = const Duration(milliseconds: 150),
    this.shimmer = true,
  });

  final VoidCallback? onPressed;
  final Widget? child;
  final GradientButtonVariant variant;
  final int gradientIndex;
  final Color? color;
  final double? width;
  final double height;
  final bool isLoading;
  final bool isDisabled;
  final bool enableHaptics;
  final bool enableSound;
  final String soundAsset;
  final Duration animationDuration;
  final bool shimmer;

  @override
  State<AdvancedButton> createState() => _AdvancedButtonState();
}

class _AdvancedButtonState extends State<AdvancedButton> {
  bool _pressed = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _soundReady = false;

  @override
  void initState() {
    super.initState();
    _preloadSound();
  }

  Future<void> _preloadSound() async {
    if (!widget.enableSound) return;
    try {
      await _audioPlayer.setSourceAsset(widget.soundAsset);
      _soundReady = true;
    } catch (_) {
      _soundReady = false;
    }
  }

  Future<void> _playClick() async {
    if (!widget.enableSound || !_soundReady) return;
    try {
      await _audioPlayer.seek(Duration.zero);
      await _audioPlayer.resume();
    } catch (_) {}
  }

  void _onTapDown(TapDownDetails details) {
    if (widget.isDisabled || widget.isLoading || widget.onPressed == null) return;
    setState(() => _pressed = true);
    HapticFeedback.lightImpact();
  }

  void _onTapUp(TapUpDetails details) {
    if (!mounted) return;
    setState(() => _pressed = false);
    if (widget.onPressed != null && !widget.isDisabled && !widget.isLoading) {
      _playClick();
      widget.onPressed!();
    }
  }

  void _onTapCancel() {
    if (!mounted) return;
    setState(() => _pressed = false);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  GradientPair get _pair {
    final i = widget.gradientIndex % AdvancedPremiumTheme.gradients.length;
    return AdvancedPremiumTheme.gradients[i];
  }

  Color get _fillColor => widget.color ?? _pair.start;

  bool get _active => widget.onPressed != null && !widget.isDisabled && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final isDisabled = !_active;

    // Base decoration
    late final Decoration decoration;
    switch (widget.variant) {
      case GradientButtonVariant.gradient:
        decoration = BoxDecoration(
          gradient: isDisabled
              ? AdvancedPremiumTheme.gradient(
                  AdvancedPremiumTheme.textMuted.withOpacity(0.5),
                  AdvancedPremiumTheme.textMuted.withOpacity(0.3),
                )
              : AdvancedPremiumTheme.gradient(_pair.start, _pair.end),
          borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
          boxShadow: isDisabled
              ? const []
              : _pressed
                  ? AdvancedPremiumTheme.shadowPressed
                  : [
                      ...AdvancedPremiumTheme.shadowRaised,
                      ...AdvancedPremiumTheme.shadowGlow(_pair.start),
                    ],
        );
        break;
      case GradientButtonVariant.glass:
        decoration = BoxDecoration(
          color: Colors.white.withOpacity(isDisabled ? 0.08 : (_pressed ? 0.14 : 0.10)),
          borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
          border: Border.all(
            color: isDisabled
                ? Colors.white.withOpacity(0.15)
                : (_pressed ? _pair.start : _pair.start.withOpacity(0.35)),
            width: 1.5,
          ),
          boxShadow: isDisabled
              ? const []
              : _pressed
                  ? AdvancedPremiumTheme.shadowPressed
                  : AdvancedPremiumTheme.shadowGlow(_pair.start),
        );
        break;
      case GradientButtonVariant.solid:
        decoration = BoxDecoration(
          color: isDisabled
              ? AdvancedPremiumTheme.textMuted.withOpacity(0.45)
              : _pressed
                  ? _fillColor.withOpacity(0.85)
                  : _fillColor,
          borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
          boxShadow: isDisabled
              ? const []
              : _pressed
                  ? AdvancedPremiumTheme.shadowPressed
                  : AdvancedPremiumTheme.shadowGlow(_fillColor),
        );
        break;
      case GradientButtonVariant.outline:
        decoration = BoxDecoration(
          color: isDisabled
              ? AdvancedPremiumTheme.surface.withOpacity(0.6)
              : AdvancedPremiumTheme.surface,
          borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
          border: Border.all(
            color: isDisabled
                ? AdvancedPremiumTheme.textMuted.withOpacity(0.35)
                : (_pressed ? _pair.start : _pair.start.withOpacity(0.5)),
            width: isDisabled ? 1 : 2,
          ),
          boxShadow: isDisabled
              ? const []
              : _pressed
                  ? AdvancedPremiumTheme.shadowPressed
                  : AdvancedPremiumTheme.shadowGlow(_pair.start),
        );
        break;
    }

    final content = AnimatedContainer(
      duration: widget.animationDuration,
      curve: Curves.easeOutCubic,
      width: widget.width,
      height: widget.height,
      decoration: decoration,
      child: Center(
        child: widget.isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation(Colors.white),
                ),
              )
            : AnimatedDefaultTextStyle.merge(
                duration: widget.animationDuration,
                curve: Curves.easeOutCubic,
                style: TextStyle(
                  color: widget.variant == GradientButtonVariant.outline
                      ? (isDisabled ? AdvancedPremiumTheme.textMuted : _pair.start)
                      : Colors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
                child: widget.child,
              ),
      ),
    );

    final interactive = IgnorePointer(
      ignoring: isDisabled,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: content,
      ),
    );

    // Shimmer overlay on gradient buttons
    if (widget.shimmer && widget.variant == GradientButtonVariant.gradient && !isDisabled && !widget.isLoading) {
      return Stack(
        children: [
          interactive,
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AdvancedPremiumTheme.radiusLg),
                gradient: _pressed
                    ? null
                    : const LinearGradient(
                        colors: [
                          Colors.transparent,
                          Color(0x40FFFFFF),
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.5, 1.0],
                        begin: Alignment(-1.0, -0.5),
                        end: Alignment(1.0, 0.5),
                      ),
              ),
            ),
          ),
        ],
      );
    }

    return interactive;
  }
}

/// Convenience text button builder.
class AdvancedTextButton extends StatelessWidget {
  const AdvancedTextButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.variant = GradientButtonVariant.gradient,
    this.gradientIndex = 0,
    this.color,
    this.width,
    this.height = 56,
    this.fontSize = 17,
    this.isLoading = false,
    this.isDisabled = false,
  });

  final VoidCallback? onPressed;
  final String text;
  final GradientButtonVariant variant;
  final int gradientIndex;
  final Color? color;
  final double? width;
  final double height;
  final double fontSize;
  final bool isLoading;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return AdvancedButton(
      onPressed: onPressed,
      variant: variant,
      gradientIndex: gradientIndex,
      color: color,
      width: width,
      height: height,
      isLoading: isLoading,
      isDisabled: isDisabled,
      child: Text(
        text,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w800),
      ),
    );
  }
}
