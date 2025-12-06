import 'package:flutter/material.dart';
import 'app_colors.dart';

/// ====================================================
/// 🧩 AppStyles - Global Text, Radius, Padding, UI Utils
/// ====================================================
/// Semua value tetap sama, hanya dirapikan & distandarkan.
/// ====================================================
class AppStyles {
  // --------------------------------------------------
  // 🔤 TEXT STYLES
  // --------------------------------------------------

  // Headings
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // Body styles
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static const TextStyle bodyLight = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  // Input Label (Login)
  static const TextStyle label = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // Small text (Login)
  static const TextStyle small = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.4,
  );

  // Button text
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.2,
  );

  // --------------------------------------------------
  // 🟦 BORDER RADIUS
  // --------------------------------------------------
  static final BorderRadius radiusSmall = BorderRadius.circular(8);
  static final BorderRadius radiusMedium = BorderRadius.circular(12);
  static final BorderRadius radiusLarge = BorderRadius.circular(18);
  static final BorderRadius radiusXLarge = BorderRadius.circular(22);
  static const Radius radiusXXLarge = Radius.circular(45);
  static final BorderRadius radiusCircle = BorderRadius.circular(100);

  // --------------------------------------------------
  // 📦 PADDING & MARGIN (Used in Login)
  // --------------------------------------------------
  static const EdgeInsets paddingSmall = EdgeInsets.all(8);
  static const EdgeInsets paddingMedium = EdgeInsets.all(16);
  static const EdgeInsets paddingLarge = EdgeInsets.all(20);
  static const EdgeInsets paddingXLarge = EdgeInsets.all(24);

  // Custom Login paddings
  static const EdgeInsets headerPadding = EdgeInsets.fromLTRB(30, 80, 30, 60);
  static const EdgeInsets contentPadding = EdgeInsets.symmetric(horizontal: 24);
  static const EdgeInsets inputPadding = EdgeInsets.all(16);

  // --------------------------------------------------
  // 🌫 SHADOWS (Used in Login)
  // --------------------------------------------------
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.12),
      blurRadius: 15,
      offset: const Offset(0, 5),
    ),
  ];

  // --------------------------------------------------
  // 🃏 CARD STYLE (Used in Login)
  // --------------------------------------------------
  static BoxDecoration cardDecoration = BoxDecoration(
    color: AppColors.surface,
    borderRadius: radiusLarge,
    boxShadow: softShadow,
  );

  // --------------------------------------------------
  // 📝 INPUT FIELD STYLES (Used in Login)
  // --------------------------------------------------
  static InputDecoration inputDecoration({
    String? hintText,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: inputPadding,

      // Normal border
      border: OutlineInputBorder(
        borderRadius: radiusLarge,
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: radiusLarge,
        borderSide: BorderSide.none,
      ),

      // Focused border
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
        borderSide: BorderSide(
          color: AppColors.primary,
          width: 2,
        ),
      ),

      hintText: hintText,
      hintStyle: const TextStyle(
        color: AppColors.textHint,
        fontSize: 14,
      ),

      labelText: labelText,
      labelStyle: label,

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
    );
  }
}
