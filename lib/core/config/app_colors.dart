import 'package:flutter/material.dart';

class AppColors {
  // Primary Brand Colors (Trust, Wisdom, Authority)
  static const Color primary = Color(0xFF2B3A67); // Deep Royal Blue
  static const Color primaryLight = Color(
    0xFF496EA7,
  ); // Lighter Blue for accents
  static const Color secondary = Color(
    0xFFE8B95F,
  ); // Muted Gold/Amber for premium feel

  // Background Colors
  static const Color background = Color(
    0xFFF9FAFC,
  ); // Very light grey-blue tint
  static const Color surface = Colors.white;
  static const Color surfaceVariant = Color(0xFFF0F2F5);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1C1E);
  static const Color textSecondary = Color(0xFF42474E);
  static const Color textTertiary = Color(0xFF72777F);

  // Status Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color success = Color(0xFF2E7D32);

  // AI/Chat Specific
  static const Color botBubble = Color(0xFFF0F2F5); // Light grey for bot
  static const Color userBubble = primary; // Primary color for user
  static const Color userBubbleText = Colors.white;

  // Modern UI Accents
  static const Color shadowColor = Color(0x1A000000); // 10% opacity black
}
