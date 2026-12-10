import 'package:flutter/material.dart';

/// Advanced multi-color premium design system — "Pro Max" tier.
///
/// Palette: deep slate base + 6 jewel-tone gradient pairs.
/// Every surface uses layered gradients, glassmorphism, and 3D depth.
class AdvancedPremiumTheme {
  // -------------------------------------------------------------------------
  // Base colors
  // -------------------------------------------------------------------------
  static const Color backgroundDeep = Color(0xFF0B0F19);   // near-black slate
  static const Color background = Color(0xFF121826);       // main canvas
  static const Color surface = Color(0xFF1C2536);          // elevated surface
  static const Color card = Color(0xFF232E42);             // card fill

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF94A3B8);

  // -------------------------------------------------------------------------
  // Jewel-tone gradient pairs (6 premium colors)
  // -------------------------------------------------------------------------
  static const Color emeraldStart = Color(0xFF10B981);
  static const Color emeraldEnd = Color(0xFF059669);

  static const Color indigoStart = Color(0xFF6366F1);
  static const Color indigoEnd = Color(0xFF4F46E5);

  static const Color amberStart = Color(0xFFF59E0B);
  static const Color amberEnd = Color(0xFFD97706);

  static const Color roseStart = Color(0xFFF43F5E);
  static const Color roseEnd = Color(0xFFE11D48);

  static const Color violetStart = Color(0xFF8B5CF6);
  static const Color violetEnd = Color(0xFF7C3AED);

  static const Color cyanStart = Color(0xFF06B6D4);
  static const Color cyanEnd = Color(0xFF0891B2);

  /// All gradient pairs for cycling across UI elements.
  static const List<GradientPair> gradients = [
    GradientPair(emeraldStart, emeraldEnd),
    GradientPair(indigoStart, indigoEnd),
    GradientPair(amberStart, amberEnd),
    GradientPair(roseStart, roseEnd),
    GradientPair(violetStart, violetEnd),
    GradientPair(cyanStart, cyanEnd),
  ];

  // -------------------------------------------------------------------------
  // 3D Depth shadows (layered for tactile pro max feel)
  // -------------------------------------------------------------------------
  static const List<BoxShadow> shadowRaised = [
    BoxShadow(color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 12)),
    BoxShadow(color: Color(0x1A000000), blurRadius: 12, offset: Offset(0, 6)),
  ];

  static const List<BoxShadow> shadowPressed = [
    BoxShadow(color: Color(0x2A000000), blurRadius: 10, offset: Offset(0, 4)),
  ];

  static const List<BoxShadow> shadowGlow(Color color) {
    return [
      BoxShadow(
        color: color.withOpacity(0.45),
        blurRadius: 28,
        offset: Offset.zero,
        spreadRadius: 2,
      ),
    ];
  }

  // -------------------------------------------------------------------------
  // Border radius
  // -------------------------------------------------------------------------
  static const double radiusSm = 12;
  static const double radiusMd = 18;
  static const double radiusLg = 28;
  static const double radiusXl = 40;
  static const double radiusFull = 999;

  // -------------------------------------------------------------------------
  // Component factories
  // -------------------------------------------------------------------------
  static LinearGradient gradient(Color start, Color end) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [start, end],
    );
  }

  static BoxDecoration glassDecoration({
    Color? color,
    double radius = radiusLg,
    Border? border,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      color: color ?? surface.withOpacity(0.55),
      borderRadius: BorderRadius.circular(radius),
      border: border ?? Border.all(color: Colors.white.withOpacity(0.10), width: 1),
      boxShadow: boxShadow ?? shadowRaised,
      backgroundBlendMode: BlendMode.color,
    );
  }
}

/// A single gradient pair.
class GradientPair {
  final Color start;
  final Color end;
  const GradientPair(this.start, this.end);
}

/// Convenience extension.
extension AdvancedThemeX on BuildContext {
  Color get bgDeep => AdvancedPremiumTheme.backgroundDeep;
  Color get bg => AdvancedPremiumTheme.background;
  Color get surface => AdvancedPremiumTheme.surface;
  Color get card => AdvancedPremiumTheme.card;
  Color get textPrimary => AdvancedPremiumTheme.textPrimary;
  Color get textSecondary => AdvancedPremiumTheme.textSecondary;
  Color get textMuted => AdvancedPremiumTheme.textMuted;
}
