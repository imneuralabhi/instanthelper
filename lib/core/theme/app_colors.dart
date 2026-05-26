import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primaryDark = Color(0xFF2B1208);
  static const Color primaryOrange = Color(0xFFF97316);
  static const Color softOrange = Color(0xFFFED7AA);
  static const Color lightOrangeSurface = Color(0xFFFFF7ED);

  static const Color mainBackground = Color(0xFFF7F2EC);
  static const Color cardBackground = Color(0xFFFFFDFB);

  static const Color primaryText = Color(0xFF1C1917);
  static const Color secondaryText = Color(0xFF78716C);

  static const Color border = Color(0xFFE7E5E4);
  static const Color surface = Color(0xFFF7F2EC);

  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  static const Color workerBlue = Color(0xFF2563EB);
  static const Color softBlue = Color(0xFFDBEAFE);
  static const Color workerDark = Color(0xFF1E40AF);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  static const Color shadow = Color(0x0D000000);
  static const Color shadowLight = Color(0x05000000);
  static const Color overlay = Color(0x80000000);

  static const Color starColor = Color(0xFFFBBF24);
  static const Color hotBadge = Color(0xFFEF4444);

  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textPrimary = Color(0xFF1C1917);
  static const Color textSecondary = Color(0xFF78716C);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryOrange, Color(0xFFEA580C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmHeaderGradient = LinearGradient(
    colors: [primaryDark, Color(0xFF1A0A04)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient workerGradient = LinearGradient(
    colors: [workerBlue, workerDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient softOrangeGradient = LinearGradient(
    colors: [softOrange, Color(0xFFFBC49A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [cardBackground, lightOrangeSurface],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient primaryGradientOld = LinearGradient(
    colors: [primaryOrange, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient workerGradientOld = LinearGradient(
    colors: [workerBlue, Color(0xFF084520)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color divider = border;
  static const Color cardBorder = border;

  static const Color primary = primaryOrange;
  static const Color accent = primaryOrange;
  static const Color primaryLight = softOrange;

  static const Color workerPrimary = workerBlue;
  static const Color workerSurface = softBlue;

  static const Color background = mainBackground;
}