import 'package:flutter/material.dart';

/// App Color Palette
/// Centralized color management for light and dark themes
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primaryColor = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF5F3DC4);
  static const Color primaryLight = Color(0xFF9B8CEA);

  // Accent Colors
  static const Color accentColor = Color(0xFFFF6B6B);
  static const Color accentDark = Color(0xFFEE5A52);
  static const Color accentLight = Color(0xFFFF8787);

  // Success (Win) Colors
  static const Color successColor = Color(0xFF00D9A3);
  static const Color successDark = Color(0xFF00B386);
  static const Color successLight = Color(0xFF51E3BA);

  // Warning Colors
  static const Color warningColor = Color(0xFFFECA57);
  static const Color warningDark = Color(0xFFEE9F27);
  static const Color warningLight = Color(0xFFFFDD7D);

  // Error Colors
  static const Color errorColor = Color(0xFFFF4757);
  static const Color errorDark = Color(0xFFE84118);
  static const Color errorLight = Color(0xFFFF6B81);

  // Neutral Colors - Light Theme
  static const Color backgroundLight = Color(0xFFF8F9FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF2D3436);
  static const Color textSecondaryLight = Color(0xFF636E72);
  static const Color dividerLight = Color(0xFFDFE6E9);

  // Neutral Colors - Dark Theme
  static const Color backgroundDark = Color(0xFF0F0F0F);
  static const Color surfaceDark = Color(0xFF1A1A1A);
  static const Color cardDark = Color(0xFF2D2D2D);
  static const Color textPrimaryDark = Color(0xFFECF0F1);
  static const Color textSecondaryDark = Color(0xFFB2BEC3);
  static const Color dividerDark = Color(0xFF2D3436);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF6C5CE7),
    Color(0xFFA29BFE),
  ];

  static const List<Color> successGradient = [
    Color(0xFF00D9A3),
    Color(0xFF55EFC4),
  ];

  static const List<Color> accentGradient = [
    Color(0xFFFF6B6B),
    Color(0xFFFF8E8E),
  ];

  static const List<Color> darkGradient = [
    Color(0xFF2D3436),
    Color(0xFF636E72),
  ];

  // Semantic Colors
  static const Color liveIndicator = Color(0xFFFF4757);
  static const Color onlineIndicator = Color(0xFF00D9A3);
  static const Color offlineIndicator = Color(0xFF636E72);

  // Team Colors (for team representations)
  static const List<Color> teamColors = [
    Color(0xFF6C5CE7), // Purple
    Color(0xFFFF6B6B), // Red
    Color(0xFF00D9A3), // Teal
    Color(0xFF4834DF), // Blue
    Color(0xFFFF9FF3), // Pink
    Color(0xFFFECA57), // Yellow
    Color(0xFF48DBF8), // Light Blue
    Color(0xFFFF6348), // Orange
  ];
}
