import 'package:material_ui/material_ui.dart';

/// Exact color palette tokens from the Aincrad HUD HTML prototypes
/// (Light Mode: Asuna Crimson; Dark Mode: Kirito Dark).
@immutable
class HudColorScheme extends ThemeExtension<HudColorScheme> {
  const HudColorScheme({
    required this.hpEmerald,
    required this.asunaCrimson,
    required this.kiritoCyan,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.surfaceDim,
    required this.surfaceBright,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.onSurface,
    required this.surfaceVariant,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.inverseSurface,
    required this.inverseOnSurface,
    required this.inversePrimary,
  });

  final Color hpEmerald;
  final Color asunaCrimson;
  final Color kiritoCyan;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color surfaceDim;
  final Color surfaceBright;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color onSurface;
  final Color surfaceVariant;
  final Color onSurfaceVariant;
  final Color outline;
  final Color outlineVariant;
  final Color inverseSurface;
  final Color inverseOnSurface;
  final Color inversePrimary;

  static const light = HudColorScheme(
    hpEmerald: Color(0xFF10B981),
    asunaCrimson: Color(0xFFB91C1C),
    kiritoCyan: Color(0xFF38BDF8),
    primary: Color(0xFF93000B),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFB91C1C),
    onPrimaryContainer: Color(0xFFFFCDC7),
    secondary: Color(0xFF9B4500),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFD8A42),
    onSecondaryContainer: Color(0xFF682C00),
    tertiary: Color(0xFF00497F),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFF0061A6),
    onTertiaryContainer: Color(0xFFC1DBFF),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    background: Color(0xFFFFF8F8),
    onBackground: Color(0xFF211A1C),
    surface: Color(0xFFFFF8F8),
    surfaceDim: Color(0xFFE5D7D9),
    surfaceBright: Color(0xFFFFF8F8),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFFF0F2),
    surfaceContainer: Color(0xFFF9EAED),
    surfaceContainerHigh: Color(0xFFF3E5E7),
    surfaceContainerHighest: Color(0xFFEEDFE1),
    onSurface: Color(0xFF211A1C),
    surfaceVariant: Color(0xFFFFDAD6),
    onSurfaceVariant: Color(0xFF5B403D),
    outline: Color(0xFF8F6F6C),
    outlineVariant: Color(0xFFE4BEB9),
    inverseSurface: Color(0xFF372E30),
    inverseOnSurface: Color(0xFFFCEDF0),
    inversePrimary: Color(0xFFFFB4AB),
  );

  static const dark = HudColorScheme(
    hpEmerald: Color(0xFF10B981),
    asunaCrimson: Color(0xFFB91C1C),
    kiritoCyan: Color(0xFF38BDF8),
    primary: Color(0xFF8ED5FF),
    onPrimary: Color(0xFF00354A),
    primaryContainer: Color(0xFF38BDF8),
    onPrimaryContainer: Color(0xFF004965),
    secondary: Color(0xFFB9C8DE),
    onSecondary: Color(0xFF233143),
    secondaryContainer: Color(0xFF39485A),
    onSecondaryContainer: Color(0xFFA7B6CC),
    tertiary: Color(0xFFFFC176),
    onTertiary: Color(0xFF472A00),
    tertiaryContainer: Color(0xFFF1A02B),
    onTertiaryContainer: Color(0xFF613B00),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    background: Color(0xFF0B1326),
    onBackground: Color(0xFFDAE2FD),
    surface: Color(0xFF0B1326),
    surfaceDim: Color(0xFF0B1326),
    surfaceBright: Color(0xFF31394D),
    surfaceContainerLowest: Color(0xFF060E20),
    surfaceContainerLow: Color(0xFF131B2E),
    surfaceContainer: Color(0xFF171F33),
    surfaceContainerHigh: Color(0xFF222A3D),
    surfaceContainerHighest: Color(0xFF2D3449),
    onSurface: Color(0xFFDAE2FD),
    surfaceVariant: Color(0xFF3E484F),
    onSurfaceVariant: Color(0xFFBDC8D1),
    outline: Color(0xFF87929A),
    outlineVariant: Color(0xFF3E484F),
    inverseSurface: Color(0xFFDAE2FD),
    inverseOnSurface: Color(0xFF283044),
    inversePrimary: Color(0xFF00668A),
  );

  @override
  HudColorScheme copyWith({
    Color? hpEmerald,
    Color? asunaCrimson,
    Color? kiritoCyan,
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceDim,
    Color? surfaceBright,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? onSurface,
    Color? surfaceVariant,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? inverseSurface,
    Color? inverseOnSurface,
    Color? inversePrimary,
  }) {
    return HudColorScheme(
      hpEmerald: hpEmerald ?? this.hpEmerald,
      asunaCrimson: asunaCrimson ?? this.asunaCrimson,
      kiritoCyan: kiritoCyan ?? this.kiritoCyan,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      tertiaryContainer: tertiaryContainer ?? this.tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer ?? this.onTertiaryContainer,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      surfaceDim: surfaceDim ?? this.surfaceDim,
      surfaceBright: surfaceBright ?? this.surfaceBright,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      onSurface: onSurface ?? this.onSurface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      inverseSurface: inverseSurface ?? this.inverseSurface,
      inverseOnSurface: inverseOnSurface ?? this.inverseOnSurface,
      inversePrimary: inversePrimary ?? this.inversePrimary,
    );
  }

  @override
  HudColorScheme lerp(covariant ThemeExtension<HudColorScheme>? other, double t) {
    if (other is! HudColorScheme) return this;
    return HudColorScheme(
      hpEmerald: Color.lerp(hpEmerald, other.hpEmerald, t)!,
      asunaCrimson: Color.lerp(asunaCrimson, other.asunaCrimson, t)!,
      kiritoCyan: Color.lerp(kiritoCyan, other.kiritoCyan, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      onPrimaryContainer:
          Color.lerp(onPrimaryContainer, other.onPrimaryContainer, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondaryContainer:
          Color.lerp(secondaryContainer, other.secondaryContainer, t)!,
      onSecondaryContainer:
          Color.lerp(onSecondaryContainer, other.onSecondaryContainer, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      tertiaryContainer:
          Color.lerp(tertiaryContainer, other.tertiaryContainer, t)!,
      onTertiaryContainer:
          Color.lerp(onTertiaryContainer, other.onTertiaryContainer, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onErrorContainer:
          Color.lerp(onErrorContainer, other.onErrorContainer, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceDim: Color.lerp(surfaceDim, other.surfaceDim, t)!,
      surfaceBright: Color.lerp(surfaceBright, other.surfaceBright, t)!,
      surfaceContainerLowest:
          Color.lerp(surfaceContainerLowest, other.surfaceContainerLowest, t)!,
      surfaceContainerLow:
          Color.lerp(surfaceContainerLow, other.surfaceContainerLow, t)!,
      surfaceContainer: Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      surfaceContainerHigh:
          Color.lerp(surfaceContainerHigh, other.surfaceContainerHigh, t)!,
      surfaceContainerHighest:
          Color.lerp(surfaceContainerHighest, other.surfaceContainerHighest, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurfaceVariant: Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      inverseSurface: Color.lerp(inverseSurface, other.inverseSurface, t)!,
      inverseOnSurface: Color.lerp(inverseOnSurface, other.inverseOnSurface, t)!,
      inversePrimary: Color.lerp(inversePrimary, other.inversePrimary, t)!,
    );
  }
}
