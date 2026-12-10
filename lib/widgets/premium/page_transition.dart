import 'package:flutter/material.dart';

/// Premium shared-axis page transition.
///
/// Use instead of the default Material fade so screen changes feel like a
/// smooth, pro max slide — classic premium mobile UX.
///
/// Example:
///   Navigator.push(context, PremiumPageTransition(builder: (_) => NextScreen()));
class PremiumPageTransition extends PageRouteBuilder {
  final Widget page;
  final Axis axis;

  PremiumPageTransition({required this.page, this.axis = Axis.horizontal})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final begin = Offset(axis == Axis.horizontal ? 1.0 : 0.0,
                axis == Axis.vertical ? 1.0 : 0.0);
            const end = Offset.zero;
            const curve = Curves.easeOutCubic;

            var tween = Tween(begin: begin, end: end)
                .chain(CurveTween(curve: curve));
            var offsetAnimation = animation.drive(tween);

            return SlideTransition(
              position: offsetAnimation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 450),
          reverseTransitionDuration: const Duration(milliseconds: 400),
        );
}

/// Premium fade + scale transition for modals / dialogs.
class PremiumFadeScaleTransition extends PageRouteBuilder {
  final Widget page;

  PremiumFadeScaleTransition({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeOutCubic)),
              child: ScaleTransition(
                scale: Tween(begin: 0.94, end: 1.0).chain(
                  CurveTween(curve: Curves.easeOutBack),
                ).animate(animation),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 350),
          reverseTransitionDuration: const Duration(milliseconds: 300),
        );
}
