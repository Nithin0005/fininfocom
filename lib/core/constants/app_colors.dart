import 'package:flutter/material.dart';

class AppColors {
  // Base Colors
  static const Color background = Color(0xFF0F172A); // Slate 900
  static const Color surface = Color(0xFF1E293B);    // Slate 800
  static const Color surfaceLight = Color(0xFF334155); // Slate 700
  static const Color textPrimary = Color(0xFFF8FAFC);  // Slate 50
  static const Color textSecondary = Color(0xFF94A3B8); // Slate 400
  static const Color textMuted = Color(0xFF64748B);    // Slate 500
  static const Color border = Color(0xFF334155);       // Slate 700

  // Primary Action Accent
  static const Color accent = Color(0xFF6366F1);       // Indigo 500
  static const Color accentLight = Color(0xFF818CF8);  // Indigo 400
  static const Color accentGlow = Color(0x336366F1);   // Glowing indigo

  // Rule 1: Odd Numbers (Amber Gradient)
  static const List<Color> oddGradient = [
    Color(0xFFF59E0B), // Amber 500
    Color(0xFFD97706), // Amber 600
  ];
  static const Color oddGlow = Color(0x33F59E0B);

  // Rule 2: Even Numbers (Electric Cyan Gradient)
  static const List<Color> evenGradient = [
    Color(0xFF06B6D4), // Cyan 500
    Color(0xFF0891B2), // Cyan 600
  ];
  static const Color evenGlow = Color(0x3306B6D4);

  // Rule 3: Prime Numbers (Purple/Pink Gradient)
  static const List<Color> primeGradient = [
    Color(0xFFD946EF), // Fuchsia 500
    Color(0xFF8B5CF6), // Violet 500
  ];
  static const Color primeGlow = Color(0x33D946EF);

  // Rule 4: Fibonacci Numbers (Emerald/Teal Gradient)
  static const List<Color> fibonacciGradient = [
    Color(0xFF10B981), // Emerald 500
    Color(0xFF059669), // Emerald 600
  ];
  static const Color fibonacciGlow = Color(0x3310B981);

  // Normal Item Colors
  static const Color normalItemBg = Color(0xFF1E293B);
  static const Color normalItemBorder = Color(0xFF334155);
  static const Color normalItemText = Color(0xFF94A3B8);
}
