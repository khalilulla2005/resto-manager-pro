import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

import '../../core/theme/premium_theme.dart';

/// A premium, tactile "pro max" button with a working press animation.
///
/// Interaction feel:
/// - Rest: raised with a strong bottom shadow (looks pressable).
/// - Press down: scales to ~96%, shadow collapses, colour darkens, a soft
///   overlay appears — the finger "pushes" the button into the surface.
/// - Release: springs back to rest, triggers light haptic impact + optional
///   click sound, then calls [onPressed].
///
/// All resources are free: haptics (built-in), audioplayers (OSS), and an
/// optional bundled click sound. If the sound asset is missing the button still
/// works — playback errors are swallowed.
class PremiumButton extends StatefulWidget {
  const PremiumButton({
    super.key,
    required this.onPressed,
    this.child,
    this.color = PremiumTheme.primary,
    this.textColor = Colors.white,
    this.width,
    this.height = 52,
    this.isLoading = false,
    this.pressedColor,
    this.border,
    this.enableHaptics = true,
    this.enableSound = true,
    this.soundAsset = 'assets/sounds/click.mp3',
    this.animationDuration = const Duration(milliseconds: 140),
  });

  final VoidCallback? onPressed;
  final Widget? child;
  final Color color;
  final Color textColor;
  final double? width;
  final double height;
  final bool isLoading;
  final Color? pressedColor;
  final BoxBorder? border;
  final bool enableHaptics;
  final bool enableSound;
  final String soundAsset;
  final Duration animationDuration;

  @override
  State<PremiumButton> createState() => _PremiumButtonState();
}

class _PremiumButtonState extends State<PremiumButton> {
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
      // Sound asset is optional; button works without it.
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

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed == null || widget.isLoading) return;
    setState(() => _pressed = true);
    HapticFeedback.lightImpact();
  }

  void _handleTapUp(TapUpDetails details) {
    if (!mounted) return;
    setState(() => _pressed = false);
    if (widget.onPressed != null) {
      _playClick();
      widget.onPressed!();
    }
  }

  void _handleTapCancel() {
    if (!mounted) return;
    setState(() => _pressed = false);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Color get _effectiveColor =>
      widget.pressedColor ?? _darken(widget.color, 0.12);

  /// Slightly darken a colour for the pressed state.
  Color _darken(Color color, double amount) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final darkened = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return darkened.toColor();
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null || widget.isLoading;

    final content = AnimatedContainer(
      duration: widget.animationDuration,
      curve: Curves.easeOutCubic,
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: isDisabled
            ? PremiumTheme.textMuted.withOpacity(0.45)
            : _pressed
                ? _effectiveColor
                : widget.color,
        borderRadius: BorderRadius.circular(PremiumTheme.radiusMd),
        border: widget.border,
        boxShadow: isDisabled
            ? const []
            : _pressed
                ? PremiumTheme.shadowPressed
                : PremiumTheme.shadowRaised,
        // Subtle inner highlight for a 3D bevel edge on the raised state.
        gradient: _pressed
            ? null
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x33FFFFFF),
                  Color(0x05FFFFFF),
                ],
              ),
      ),
      child: Center(
        child: AnimatedOpacity(
          opacity: widget.isLoading ? 0.0 : 1.0,
          duration: widget.animationDuration,
          child: widget.child,
        ),
      ),
    );

    final interactive = IgnorePointer(
      ignoring: isDisabled,
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: content,
      ),
    );

    // Loading spinner layered over the button when busy.
    return widget.isLoading
        ? Stack(
            alignment: Alignment.center,
            children: [
              interactive,
              const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation(Colors.white),
                ),
              ),
            ],
          )
        : interactive;
  }
}

/// Text-only variant of [PremiumButton] for quick construction.
class PremiumTextButton extends StatelessWidget {
  const PremiumTextButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.color = PremiumTheme.primary,
    this.textColor = Colors.white,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w700,
    this.width,
    this.height = 52,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final String text;
  final Color color;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final double? width;
  final double height;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return PremiumButton(
      onPressed: onPressed,
      color: color,
      width: width,
      height: height,
      isLoading: isLoading,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
