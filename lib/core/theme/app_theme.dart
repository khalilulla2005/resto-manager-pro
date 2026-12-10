import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppTheme {
  static ShadThemeData lightTheme = const ShadThemeData(
    colorScheme: ShadZincColorScheme.light,
    shadGray: ShadColor(0xFF6B7280),
    fontFamily: 'Inter',
  );

  static ShadThemeData darkTheme = const ShadThemeData(
    colorScheme: ShadZincColorScheme.dark,
    shadGray: ShadColor(0xFF9CA3AF),
    fontFamily: 'Inter',
  );
}