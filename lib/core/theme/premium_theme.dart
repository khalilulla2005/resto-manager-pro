import 'package:flutter/material.dart';

/// Premium design system for RestoManager.
///
/// Built on free, open-source resources only:
/// - Flutter Material (built-in)
/// - flutter_animate (entry/stagger/interaction animations)
/// - shadcn_ui (component primitives)
///
/// Palette: premium white base with slate surfaces and jewel-tone accents
/// (emerald, indigo, amber, rose). 3D depth is achieved with layered box
/// shadows and gradient borders — no paid assets required.
class PremiumTheme {
  // -------------------------------------------------------------------------
  // Colors — premium white base + accent colours
  // -------------------------------------------------------------------------
  static const Color background = Color(0xFFFAFBFD); // near-white canvas
  static const Color surface = Color(0xFFF5F7FA);    // elevated surface
  static const Color card = Color(0xFFFFFFFF);       // pure white cards

  static const Color textPrimary = Color(0xFF0F172A);   // slate-900
  static const Color textSecondary = Color(0xFF475569); // slate-600
  static const Color textMuted = Color(0xFF94A3B8);     // slate-400

  // Accent colours (jewel tones)
  static const Color primary = Color(0xFF10B981);   // emerald-500
  static const Color primaryDark = Color(0xFF059669); // emerald-600
  static const Color secondary = Color(0xFF6366F1); // indigo-500
  static const Color secondaryDark = Color(0xFF4F46E5); // indigo-600
  static const Color accentAmber = Color(0xFFF59E0B); // amber-500
  static const Color accentRose = Color(0xFFF43F5E); // rose-500

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFFBBF24);
  static const Color error = Color(0xFFF87171);
  static const Color info = Color(0xFF38BDF8);

  static const Color borderLight = Color(0xFFE2E8F0); // slate-200
  static const Color borderFocus = Color(0xFF10B981);

  // 3D button pressed overlay
  static const Color pressOverlay = Color(0x1A000000); // soft black overlay

  // -------------------------------------------------------------------------
  // 3D Depth / Elevation (layered shadows for a "pro max" tactile look)
  // -------------------------------------------------------------------------
  static const List<BoxShadow> shadowSoft = [
    BoxShadow(
      color: Color(0x0F0F172A),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  /// Raised 3D button default state — strong bottom shadow makes it look pressable.
  static const List<BoxShadow> shadowRaised = [
    BoxShadow(
      color: Color(0x1A0F172A),
      blurRadius: 20,
      offset: Offset(0, 10),
    ),
    BoxShadow(
      color: Color(0x0C0F172A),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  /// Pressed state — shadow collapses as the button is "pushed down".
  static const List<BoxShadow> shadowPressed = [
    BoxShadow(
      color: Color(0x120F172A),
      blurRadius: 8,
      offset: Offset(0, 3),
    ),
  ];

  /// Card 3D bevel — light top-left highlight + dark bottom-right shadow.
  static const List<BoxShadow> shadowCard = [
    BoxShadow(
      color: Color(0x080F172A),
      blurRadius: 24,
      offset: Offset(0, 12),
    ),
    BoxShadow(
      color: Colors.white,
      blurRadius: 1,
      offset: Offset(-1, -1),
      spreadRadius: -1,
    ),
  ];

  // -------------------------------------------------------------------------
  // Border radius
  // -------------------------------------------------------------------------
  static const double radiusSm = 10;
  static const double radiusMd = 16;
  static const double radiusLg = 24;
  static const double radiusXl = 32;
  static const double radiusFull = 999;

  // -------------------------------------------------------------------------
  // Spacing
  // -------------------------------------------------------------------------
  static const double spaceXs = 6;
  static const double spaceSm = 12;
  static const double spaceMd = 20;
  static const double spaceLg = 28;
  static const double spaceXl = 40;

  // -------------------------------------------------------------------------
  // Component themes
  // -------------------------------------------------------------------------
  static ButtonStyle premiumButtonStyle(Color color) {
    return ElevatedButton.styleFrom(
      backgroundColor: color,
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      animationDuration: const Duration(milliseconds: 120),
    );
  }

  static InputDecorationTheme premiumInputDecoration() {
    return const InputDecorationTheme(
      filled: true,
      fillColor: surface,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        borderSide: BorderSide(color: borderLight, width: 1.5),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        borderSide: BorderSide(color: borderLight, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        borderSide: BorderSide(color: borderFocus, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        borderSide: BorderSide(color: error, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radiusMd)),
        borderSide: BorderSide(color: error, width: 2),
      ),
      hintStyle: TextStyle(color: textMuted, fontSize: 14),
    );
  }
}

/// Convenience extension so any widget can read the premium theme values.
extension PremiumThemeData on BuildContext {
  Color get bg => PremiumTheme.background;
  Color get surface => PremiumTheme.surface;
  Color get card => PremiumTheme.card;
  Color get textPrimary => PremiumTheme.textPrimary;
  Color get textSecondary => PremiumTheme.textSecondary;
  Color get textMuted => PremiumTheme.textMuted;
  Color get primary => PremiumTheme.primary;
  Color get primaryDark => PremiumTheme.primaryDark;
  Color get secondary => PremiumTheme.secondary;
  Color get accentAmber => PremiumTheme.accentAmber;
  Color get accentRose => PremiumTheme.accentRose;
}
