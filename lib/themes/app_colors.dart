import 'package:flutter/material.dart';

/// ===========================================
/// 🎨 AppColors - Security App Color Palette
/// ===========================================
/// Struktur dirapikan:
/// - Konsisten urutan kategori
/// - Komentar diperjelas
/// - Gradient disusun rapih
/// - Tidak ada perubahan nilai warna
/// ===========================================
class AppColors {
  // ------------------------------
  // 🌐 Brand & Primary Colors
  // ------------------------------
  static const Color primary = Color(0xFF4F8BFF);         // Blue
  static const Color primaryVariant = Color(0xFF3D5BF6);  // Darker Blue
  static const Color secondary = Color(0xFF4FD6C9);       // Teal
  static const Color primaryLight = Color(0xFFEAF4FF);

  // ------------------------------
  // 🎯 Accent Colors
  // ------------------------------
  static const Color accent = Color(0xFFFFB74D);

  // ------------------------------
  // ⚠️ State Colors
  // ------------------------------
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);

  // ------------------------------
  // 🧱 Background & Surface Colors
  // ------------------------------
  static const Color backgroundLight = Color(0xFFF6F7FB);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF2C2C2C);

  // ------------------------------
  // ✏️ Text Colors
  // ------------------------------
  static const Color textPrimary = Color(0xFF1C1B1F);
  static const Color textSecondary = Color(0xFF49454F);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textDisabled = Color(0xFFCAC4D0);

  // ------------------------------
  // 📦 UI / Border / Other
  // ------------------------------
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color shadow = Color.fromRGBO(0, 0, 0, 0.05);

  // ------------------------------
  // 🌈 Gradient Colors
  // ------------------------------
  static const Gradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF4F8BFF),
      Color(0xFF4FD6C9),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient buttonGradient = LinearGradient(
    colors: [
      Color(0xFF4F8BFF),
      Color(0xFF4FD6C9),
    ],
  );

  static const Gradient cardGradient = LinearGradient(
    colors: [
      Color(0xFF4FD6C9),
      Color(0xFF4F8BFF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
