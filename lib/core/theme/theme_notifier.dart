import 'package:flutter/material.dart';

/// Simple ValueNotifier-based theme manager.
/// Toggle dark/light mode from anywhere via the [themeNotifier] singleton.
class ThemeNotifier extends ValueNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.light);

  bool get isDarkMode => value == ThemeMode.dark;

  void toggleTheme() {
    value = isDarkMode ? ThemeMode.light : ThemeMode.dark;
  }
}

/// Global singleton — no external state-management package needed.
final ThemeNotifier themeNotifier = ThemeNotifier();
