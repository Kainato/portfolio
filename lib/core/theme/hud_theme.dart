import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'hud_colors.dart';
import 'hud_tokens.dart';
import 'hud_typography.dart';

/// Builds Light ("Asuna Crimson") and Dark ("Kirito Dark") Material [ThemeData]
/// instances backed by [HudColorScheme] and [HudTypography] extensions.
abstract final class HudTheme {
  static ThemeData get light => _build(Brightness.light, HudColorScheme.light);
  static ThemeData get dark => _build(Brightness.dark, HudColorScheme.dark);

  static ThemeData _build(Brightness brightness, HudColorScheme palette) {
    final typography = HudTypography.fromColors(
      onSurface: palette.onSurface,
      onSurfaceVariant: palette.onSurfaceVariant,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: palette.onPrimary,
      primaryContainer: palette.primaryContainer,
      onPrimaryContainer: palette.onPrimaryContainer,
      secondary: palette.secondary,
      onSecondary: palette.onSecondary,
      secondaryContainer: palette.secondaryContainer,
      onSecondaryContainer: palette.onSecondaryContainer,
      tertiary: palette.tertiary,
      onTertiary: palette.onTertiary,
      tertiaryContainer: palette.tertiaryContainer,
      onTertiaryContainer: palette.onTertiaryContainer,
      error: palette.error,
      onError: palette.onError,
      errorContainer: palette.errorContainer,
      onErrorContainer: palette.onErrorContainer,
      surface: palette.surface,
      onSurface: palette.onSurface,
      surfaceContainerLowest: palette.surfaceContainerLowest,
      surfaceContainerLow: palette.surfaceContainerLow,
      surfaceContainer: palette.surfaceContainer,
      surfaceContainerHigh: palette.surfaceContainerHigh,
      surfaceContainerHighest: palette.surfaceContainerHighest,
      onSurfaceVariant: palette.onSurfaceVariant,
      outline: palette.outline,
      outlineVariant: palette.outlineVariant,
      inverseSurface: palette.inverseSurface,
      onInverseSurface: palette.inverseOnSurface,
      inversePrimary: palette.inversePrimary,
      shadow: Colors.black,
      scrim: Colors.black,
    );

    final baseTextTheme = ThemeData(brightness: brightness).textTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: palette.background,
      dividerColor: palette.outlineVariant,
      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: baseTextTheme.copyWith(
        displayLarge: typography.displayLg,
        headlineLarge: typography.headlineLg,
        headlineMedium: typography.headlineMd,
        titleLarge: typography.titleLg,
        titleMedium: typography.titleMd,
        bodyLarge: typography.bodyLg,
        bodyMedium: typography.bodyMd,
        bodySmall: typography.bodySm,
        labelLarge: typography.labelLg,
        labelMedium: typography.labelMd,
        labelSmall: typography.labelSm,
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceContainerLowest,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
          side: BorderSide(color: palette.outlineVariant),
        ),
      ),
      extensions: [palette, typography],
    );
  }
}

/// Convenient [BuildContext] accessors for the HUD design system.
extension HudThemeContext on BuildContext {
  HudColorScheme get hudColors =>
      Theme.of(this).extension<HudColorScheme>() ?? HudColorScheme.light;

  HudTypography get hudText =>
      Theme.of(this).extension<HudTypography>() ??
      HudTypography.fromColors(
        onSurface: hudColors.onSurface,
        onSurfaceVariant: hudColors.onSurfaceVariant,
      );
}
