import 'package:flutter/material.dart';

/// Official Zalo High-Fi Design Tokens (Synced 1:1 with Figma Variables)
class ZaloColors {
  ZaloColors._();

  // Brand Primitives
  static const Color primary = Color(0xFF0068FF);
  static const Color primaryDark = Color(0xFF0052CC);
  static const Color skyAccent = Color(0xFF0084FF);
  static const Color brandSoft = Color(0xFFEBF3FF);
  static const Color brandBorder = Color(0xFFBFDBFE);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color bgCanvas = Color(0xFFF4F6F9);
  static const Color chatCanvas = Color(0xFFE9EEF5);
  static const Color bubbleMe = Color(0xFFE5F1FF);
  static const Color border = Color(0xFFE2E8F0);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textPrimary = Color(0xFF0F172A);

  // Dark surfaces (Calls, Stories, Dark Mode)
  static const Color darkBg = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkCallEnd = Color(0xFF1E3A5F);
  static const Color darkBorder = Color(0xFF334155);

  // Semantic Status
  static const Color online = Color(0xFF10B981);
  static const Color onlineSoft = Color(0xFFECFDF5);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerSoft = Color(0xFFFEF2F2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningSoft = Color(0xFFFFFBEB);
  static const Color violet = Color(0xFF7C3AED);
  static const Color pink = Color(0xFFEC4899);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, skyAccent],
  );

  static const LinearGradient callGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [darkBg, darkCallEnd, darkBg],
  );

  static Color alpha(Color color, double opacity) =>
      color.withAlpha((opacity.clamp(0.0, 1.0) * 255).round());
}
