import 'package:material_ui/material_ui.dart';

/// Barbell Therapy Gym-Themed Design System Colors (Forged Iron + Crimson Bull).
class AppColors {
  AppColors._();

  // Dark theme surfaces (Gym rubber-mat black & gunmetal steel)
  static const Color bgDark = Color(0xFF0C0D10);
  static const Color surfaceDark = Color(0xFF16181D);
  static const Color surfaceRaisedDark = Color(0xFF20232B);
  static const Color borderDark = Color(0xFF2D313B);

  // Light theme surfaces
  static const Color bgLight = Color(0xFFF6F6F8);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceRaisedLight = Color(0xFFECEEF2);
  static const Color borderLight = Color(0xFFDADDE5);

  // Accent (Championship Crimson Red matching Barbell Therapy crest)
  static const Color accent = Color(0xFFE53935);
  static const Color accentHighlight = Color(0xFFFF5252);
  static const Color onAccent = Color(0xFFFFFFFF);
  static const Color accentDarkContainer = Color(0xFF291416);
  static const Color accentDarkBorder = Color(0xFF5E2225);

  // Text
  static const Color textPrimaryDark = Color(0xFFF4F5F7);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);
  static const Color textMutedDark = Color(0xFF6B7280);

  static const Color textPrimaryLight = Color(0xFF111318);
  static const Color textSecondaryLight = Color(0xFF5B616E);

  // Status colors (High-contrast athletic palette)
  static const Color statusActive = Color(0xFF22C55E);
  static const Color statusExpiring = Color(0xFFF59E0B);
  static const Color statusExpired = Color(0xFFEF4444);
  static const Color statusFrozen = Color(0xFF38BDF8);
  static const Color statusUpcoming = Color(0xFFA78BFA);
  static const Color statusNoPlan = Color(0xFF9CA3AF);

  // WhatsApp Message Preview
  static const Color whatsappBubble = Color(0xFF1B3328);
  static const Color whatsappText = Color(0xFFE6F4EC);

  /// Radius used by cards / sheets.
  static const double radius = 14;

  /// Minimum tap target.
  static const double minTapTarget = 48;
}
