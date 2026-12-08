import 'package:flutter/material.dart';

class AppColors {
  // Brand Primary (KlikKompor Vibrant Flame Orange from Figma: #FA7D10)
  static const Color primary = Color(0xFFFA7D10);
  static const Color primaryDark = Color(0xFFD66304);
  static const Color primaryLight = Color(0xFFFFF3E8);
  static const Color primaryAccent = Color(0xFFFF8D28);

  // Brand Secondary (Technician Blue)
  static const Color secondary = Color(0xFF2563EB);
  static const Color secondaryLight = Color(0xFFDBEAFE);

  // Accent
  static const Color accent = Color(0xFF7C3AED);

  // Figma Neutral & UI Palette
  static const Color background = Colors.white;
  static const Color surface = Colors.white;
  static const Color card = Colors.white;
  static const Color inputBg = Color(0xFFF3F3F5);
  static const Color inputBorder = Color(0xFF1E1E1E);
  static const Color cardBorder = Color(0xFFB2B2B2);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFD9D9D9);
  static const Color chipInactive = Color(0xFFD9D9DD);

  // Typography Palette from Figma
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF5D5555);
  static const Color textMuted = Color(0xFF767676);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color textLight = Colors.white;

  // Status & Feedback from Figma
  static const Color success =
      Color(0xFF43BA75); // Figma "Selesai" tag: rgb(67, 186, 117)
  static const Color successLight = Color(0xFFE8F8EF);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);

  // Warna status pesanan (tracking customer & slider teknisi)
  static const Color statusAllowed = success;             // hijau: diterima & selesai
  static const Color statusPending = Color(0xFFFDE68A);   // kuning pucat: menunggu
  static const Color statusOnPending = Color(0xFF854D0E); // ikon/teks di atas kuning
  static const Color statusDenied = danger;               // merah: ditolak/dibatalkan

  /// Warna status dari nilai status backend.
  static Color statusColor(String? status) {
    switch (status) {
      case 'pending':
        return statusPending;
      case 'cancelled':
      case 'canceled':
      case 'rejected':
        return statusDenied;
      default: // accepted, on_the_way, arrived, in_progress, completed
        return statusAllowed;
    }
  }

  // Star Rating
  static const Color star = Color(0xFFFFB800);

  // Role Badges
  static const Color customerBadge = Color(0xFFFA7D10);
  static const Color technicianBadge = Color(0xFF2563EB);
  static const Color adminBadge = Color(0xFF7C3AED);

  static const Color bannerOrange = Color(0xFFE85D04);
  static const Color bannerNavy = Color(0xFF1A1A2E);
  static const Color bannerBrown = Color(0xFF2D1515);
  static const Color bannerGreen = Color(0xFF0D3B2E);
  static const Color bannerDarkGreen = Color(0xFF0A2E20);
  static const Color mutedGrey = Color(0xFF8B8787);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color softGrey = Color(0xFFD8D8D8);
  static const Color paleBackground = Color(0xFFF2F4FA);
  static const Color purpleText = Color(0xFF4F378A);
  static const Color darkText = Color(0xFF303445);
  static const Color paleOrange = Color(0xFFFFF7ED);
  static const Color paleBorder = Color(0xFFD0D0D0);
  static const Color paleDivider = Color(0xFFE7E7E7);
  static const Color chatInput = Color(0xFFF3EEF6);
  static const Color chatBorder = Color(0xFFD5CFD9);
  static const Color chatGrey = Color(0xFFD1D1D1);
  static const Color chatInactive = Color(0xFFE4E4E4);
  static const Color chatMuted = Color(0xFFB8B8B8);
  static const Color chatPurple = Color(0xFFE8D9FF);
  static const Color chatPurpleDark = Color(0xFF60409B);
  static const Color slate = Color(0xFF1E293B);
  static const Color paymentDivider = Color(0xFFD9D9D9);
  static const Color addressBackground = Color(0xFFF9F9F9);
  static const Color addressSelected = Color(0xFFFFF1E6);
  static const Color addressOrange = Color(0xFFFF7900);
  static const Color addressBorder = Color(0xFFE2E2E2);
  static const Color addressAccent = Color(0xFFFFD9B5);
  static const Color addressLight = Color(0xFFFFE2C9);
  static const Color addressDark = Color(0xFFE66F00);
  static const Color trackingOrange = Color(0xFFEA580C);
  static const Color trackingOrangeLight = Color(0xFFF97316);
  static const Color trackingBorder = Color(0xFFFFD8A8);
  static const Color trackingSoft = Color(0xFFFFEAD5);
  static const Color trackingPale = Color(0xFFFFEFE2);
  static const Color lightGreyBorder = Color(0xFFEEEEEE);
  static const Color mediumGrey = Color(0xFFE0E0E0);
}
