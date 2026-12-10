import 'package:flutter/material.dart';

import '../../core/theme/premium_theme.dart';

/// A premium text input with a working focus animation.
///
/// On focus the field lifts slightly, the border glows emerald, and a soft
/// shadow appears — giving a tactile, pro max feel without any paid assets.
class PremiumInput extends StatefulWidget {
  const PremiumInput({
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

  @override
  State<PremiumInput> createState() => _PremiumInputState();
}

class _PremiumInputState extends State<PremiumInput> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, _focused ? -2 : 0, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null) ...[
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              style: TextStyle(
                color: _focused ? PremiumTheme.primary : PremiumTheme.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
              child: Text(widget.label!),
            ),
            const SizedBox(height: 8),
          ],
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: widget.enabled ? PremiumTheme.surface : PremiumTheme.textMuted.withOpacity(0.12),
              borderRadius: BorderRadius.circular(PremiumTheme.radiusMd),
              border: Border.all(
                color: !widget.enabled
                    ? PremiumTheme.textMuted.withOpacity(0.35)
                    : _focused
                        ? PremiumTheme.borderFocus
                        : PremiumTheme.borderLight,
                width: _focused ? 2 : 1.5,
              ),
              boxShadow: _focused
                  ? [
                      BoxShadow(
                        color: PremiumTheme.primary.withOpacity(0.18),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ]
                  : [],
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
                color: PremiumTheme.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              cursorColor: PremiumTheme.primary,
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: TextStyle(
                  color: PremiumTheme.textMuted,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w500,
                ),
                prefixIcon: widget.prefixIcon != null
                    ? Icon(
                        widget.prefixIcon,
                        color: _focused ? PremiumTheme.primary : PremiumTheme.textMuted,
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                errorStyle: const TextStyle(color: PremiumTheme.error, fontSize: 12),
                errorMaxLines: 2,
              ),
              onChanged: widget.onChanged,
              onTap: widget.onTap,
              onTapOutside: (_) {
                if (mounted) setState(() => _focused = false);
              },
              validator: widget.validator,
            ),
          ),
        ],
      ),
    );
  }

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
}
