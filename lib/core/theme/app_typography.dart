import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTypography {
  static TextTheme get textTheme {
    final body = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);
    final headlines = GoogleFonts.spaceGroteskTextTheme(body);
    return headlines.copyWith(
      displayLarge: GoogleFonts.spaceGrotesk(
        fontSize: 48,
        height: 56 / 48,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.44,
        color: AppColors.text,
      ),
      displayMedium: GoogleFonts.spaceGrotesk(
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.9,
        color: AppColors.text,
      ),
      displaySmall: GoogleFonts.spaceGrotesk(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.64,
        color: AppColors.text,
      ),
      headlineMedium: GoogleFonts.spaceGrotesk(
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.36,
        color: AppColors.text,
      ),
      headlineSmall: GoogleFonts.spaceGrotesk(
        fontSize: 18,
        height: 26 / 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.18,
        color: AppColors.text,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 18,
        height: 28 / 18,
        color: AppColors.text,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 18,
        height: 28 / 18,
        color: AppColors.mutedText,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 15,
        height: 24 / 15,
        color: AppColors.mutedText,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 13,
        height: 20 / 13,
        color: AppColors.mutedText,
      ),
      labelLarge: GoogleFonts.jetBrainsMono(
        fontSize: 12,
        height: 18 / 12,
        color: AppColors.mutedText,
      ),
      labelMedium: GoogleFonts.jetBrainsMono(
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.88,
        color: AppColors.mutedText,
      ),
      labelSmall: GoogleFonts.jetBrainsMono(
        fontSize: 10,
        height: 15 / 10,
        color: AppColors.subtleText,
      ),
    );
  }
}
