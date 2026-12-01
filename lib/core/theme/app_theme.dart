import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tokens de cor, tipografia, espaçamento e forma do sistema visual do app.
@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.spaceXs,
    required this.spaceSm,
    required this.spaceMd,
    required this.spaceLg,
    required this.spaceXl,
    required this.gutter,
    required this.gutterMobile,
    required this.margin,
    required this.marginMobile,
    required this.radiusSm,
    required this.radiusDefault,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusXl,
    required this.radiusFull,
    required this.structuralBorder,
    required this.gridLine,
    required this.hoverBorder,
    required this.cyanGlow,
    required this.telemetry,
    required this.tertiaryText,
    required this.codeLarge,
    required this.codeSmall,
    required this.labelCode,
  });

  final double spaceXs;
  final double spaceSm;
  final double spaceMd;
  final double spaceLg;
  final double spaceXl;
  final double gutter;
  final double gutterMobile;
  final double margin;
  final double marginMobile;
  final double radiusSm;
  final double radiusDefault;
  final double radiusMd;
  final double radiusLg;
  final double radiusXl;
  final double radiusFull;
  final Color structuralBorder;
  final Color gridLine;
  final Color hoverBorder;
  final Color cyanGlow;
  final Color telemetry;
  final Color tertiaryText;
  final TextStyle codeLarge;
  final TextStyle codeSmall;
  final TextStyle labelCode;

  @override
  AppThemeTokens copyWith({
    double? spaceXs,
    double? spaceSm,
    double? spaceMd,
    double? spaceLg,
    double? spaceXl,
    double? gutter,
    double? gutterMobile,
    double? margin,
    double? marginMobile,
    double? radiusSm,
    double? radiusDefault,
    double? radiusMd,
    double? radiusLg,
    double? radiusXl,
    double? radiusFull,
    Color? structuralBorder,
    Color? gridLine,
    Color? hoverBorder,
    Color? cyanGlow,
    Color? telemetry,
    Color? tertiaryText,
    TextStyle? codeLarge,
    TextStyle? codeSmall,
    TextStyle? labelCode,
  }) => AppThemeTokens(
    spaceXs: spaceXs ?? this.spaceXs,
    spaceSm: spaceSm ?? this.spaceSm,
    spaceMd: spaceMd ?? this.spaceMd,
    spaceLg: spaceLg ?? this.spaceLg,
    spaceXl: spaceXl ?? this.spaceXl,
    gutter: gutter ?? this.gutter,
    gutterMobile: gutterMobile ?? this.gutterMobile,
    margin: margin ?? this.margin,
    marginMobile: marginMobile ?? this.marginMobile,
    radiusSm: radiusSm ?? this.radiusSm,
    radiusDefault: radiusDefault ?? this.radiusDefault,
    radiusMd: radiusMd ?? this.radiusMd,
    radiusLg: radiusLg ?? this.radiusLg,
    radiusXl: radiusXl ?? this.radiusXl,
    radiusFull: radiusFull ?? this.radiusFull,
    structuralBorder: structuralBorder ?? this.structuralBorder,
    gridLine: gridLine ?? this.gridLine,
    hoverBorder: hoverBorder ?? this.hoverBorder,
    cyanGlow: cyanGlow ?? this.cyanGlow,
    telemetry: telemetry ?? this.telemetry,
    tertiaryText: tertiaryText ?? this.tertiaryText,
    codeLarge: codeLarge ?? this.codeLarge,
    codeSmall: codeSmall ?? this.codeSmall,
    labelCode: labelCode ?? this.labelCode,
  );

  @override
  AppThemeTokens lerp(covariant AppThemeTokens? other, double t) {
    if (other == null) return this;
    return AppThemeTokens(
      spaceXs: _lerpDouble(spaceXs, other.spaceXs, t),
      spaceSm: _lerpDouble(spaceSm, other.spaceSm, t),
      spaceMd: _lerpDouble(spaceMd, other.spaceMd, t),
      spaceLg: _lerpDouble(spaceLg, other.spaceLg, t),
      spaceXl: _lerpDouble(spaceXl, other.spaceXl, t),
      gutter: _lerpDouble(gutter, other.gutter, t),
      gutterMobile: _lerpDouble(gutterMobile, other.gutterMobile, t),
      margin: _lerpDouble(margin, other.margin, t),
      marginMobile: _lerpDouble(marginMobile, other.marginMobile, t),
      radiusSm: _lerpDouble(radiusSm, other.radiusSm, t),
      radiusDefault: _lerpDouble(radiusDefault, other.radiusDefault, t),
      radiusMd: _lerpDouble(radiusMd, other.radiusMd, t),
      radiusLg: _lerpDouble(radiusLg, other.radiusLg, t),
      radiusXl: _lerpDouble(radiusXl, other.radiusXl, t),
      radiusFull: _lerpDouble(radiusFull, other.radiusFull, t),
      structuralBorder: Color.lerp(structuralBorder, other.structuralBorder, t)!,
      gridLine: Color.lerp(gridLine, other.gridLine, t)!,
      hoverBorder: Color.lerp(hoverBorder, other.hoverBorder, t)!,
      cyanGlow: Color.lerp(cyanGlow, other.cyanGlow, t)!,
      telemetry: Color.lerp(telemetry, other.telemetry, t)!,
      tertiaryText: Color.lerp(tertiaryText, other.tertiaryText, t)!,
      codeLarge: TextStyle.lerp(codeLarge, other.codeLarge, t)!,
      codeSmall: TextStyle.lerp(codeSmall, other.codeSmall, t)!,
      labelCode: TextStyle.lerp(labelCode, other.labelCode, t)!,
    );
  }

  static double _lerpDouble(double a, double b, double t) => a + (b - a) * t;
}

/// Temas claro e escuro baseados no sistema visual Obsidian Engineering.
abstract final class AppTheme {
  static const Color electricCyan = Color(0xFF22D3EE);
  static const Color cyanHover = Color(0xFF67E8F9);
  static const Color telemetryLime = Color(0xFFA3E635);
  static const Color deepInk = Color(0xFF0B0F17);
  static const Color darkSurface = Color(0xFF121826);
  static const Color darkSurfaceHigh = Color(0xFF1A2234);
  static const Color darkBorder = Color(0xFF1F2937);
  static const Color darkMuted = Color(0xFF9CA3AF);
  static const Color darkTertiary = Color(0xFF4B5563);

  static final ThemeData light = _buildTheme(brightness: Brightness.light);
  static final ThemeData dark = _buildTheme(brightness: Brightness.dark);

  static ThemeData _buildTheme({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = isDark ? _darkColorScheme : _lightColorScheme;
    final defaults = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
    );
    final inter = GoogleFonts.interTextTheme(defaults.textTheme).apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );
    final headings = GoogleFonts.spaceGroteskTextTheme(inter);
    final mono = GoogleFonts.jetBrainsMonoTextTheme(inter);
    final textTheme = inter.copyWith(
      displayLarge: headings.displayLarge?.copyWith(
        fontSize: 48,
        height: 56 / 48,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.44,
      ),
      displayMedium: headings.displayMedium?.copyWith(
        fontSize: 36,
        height: 44 / 36,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.9,
      ),
      displaySmall: headings.displaySmall?.copyWith(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.64,
      ),
      headlineLarge: headings.headlineLarge?.copyWith(
        fontSize: 26,
        height: 34 / 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.52,
      ),
      headlineMedium: headings.headlineMedium?.copyWith(
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.36,
      ),
      headlineSmall: headings.headlineSmall?.copyWith(
        fontSize: 18,
        height: 26 / 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.18,
      ),
      bodyLarge: inter.bodyLarge?.copyWith(fontSize: 18, height: 28 / 18),
      bodyMedium: inter.bodyMedium?.copyWith(fontSize: 15, height: 24 / 15),
      bodySmall: inter.bodySmall?.copyWith(fontSize: 13, height: 20 / 13),
      labelMedium: mono.labelMedium?.copyWith(
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.88,
      ),
    );
    final tokens = AppThemeTokens(
      spaceXs: 4,
      spaceSm: 8,
      spaceMd: 16,
      spaceLg: 24,
      spaceXl: 40,
      gutter: 24,
      gutterMobile: 16,
      margin: 48,
      marginMobile: 20,
      radiusSm: 6,
      radiusDefault: 8,
      radiusMd: 12,
      radiusLg: 16,
      radiusXl: 24,
      radiusFull: 9999,
      structuralBorder: isDark ? darkBorder : const Color(0xFFCBD5E1),
      gridLine: isDark
          ? const Color(0x73293647)
          : const Color(0x33293647),
      hoverBorder: isDark
          ? const Color(0x6622D3EE)
          : const Color(0x990E7490),
      cyanGlow: isDark
          ? const Color(0x2622D3EE)
          : const Color(0x1F0E7490),
      telemetry: isDark
          ? telemetryLime
          : const Color(0xFF4D7C0F),
      tertiaryText: isDark ? darkTertiary : const Color(0xFF64748B),
      codeLarge: mono.bodyMedium!.copyWith(
        fontSize: 14,
        height: 22 / 14,
        fontWeight: FontWeight.w500,
      ),
      codeSmall: mono.bodySmall!.copyWith(
        fontSize: 12,
        height: 18 / 12,
        letterSpacing: 0.24,
      ),
      labelCode: mono.labelMedium!.copyWith(
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.88,
      ),
    );

    return defaults.copyWith(
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      extensions: [tokens],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: tokens.structuralBorder),
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: tokens.structuralBorder),
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: colorScheme.surfaceContainerLow,
      ),
      dividerTheme: DividerThemeData(color: colorScheme.outlineVariant),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: tokens.tertiaryText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: BorderSide(color: tokens.structuralBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: BorderSide(color: tokens.structuralBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusMd),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: tokens.structuralBorder),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusMd),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: colorScheme.primary),
      ),
      iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(
          mouseCursor: WidgetStatePropertyAll(SystemMouseCursors.click),
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        mouseCursor: WidgetStatePropertyAll(SystemMouseCursors.click),
      ),
    );
  }

  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: electricCyan,
    onPrimary: deepInk,
    primaryContainer: Color(0xFF005763),
    onPrimaryContainer: Color(0xFFA2EEFF),
    secondary: telemetryLime,
    onSecondary: deepInk,
    secondaryContainer: Color(0xFF304B00),
    onSecondaryContainer: Color(0xFFB2F746),
    tertiary: Color(0xFF7BD0FF),
    onTertiary: deepInk,
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    surface: Color(0xFF0B0F17),
    onSurface: Color(0xFFF9FAFB),
    surfaceDim: Color(0xFF0B0F17),
    surfaceBright: Color(0xFF353942),
    surfaceContainerLowest: Color(0xFF080B12),
    surfaceContainerLow: darkSurface,
    surfaceContainer: Color(0xFF151D2A),
    surfaceContainerHigh: darkSurfaceHigh,
    surfaceContainerHighest: Color(0xFF263044),
    outline: Color(0xFF859397),
    outlineVariant: darkBorder,
    inverseSurface: Color(0xFFF9FAFB),
    onInverseSurface: deepInk,
    inversePrimary: Color(0xFF006877),
  );

  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: Color(0xFF0E7490),
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFCFFAFE),
    onPrimaryContainer: Color(0xFF164E63),
    secondary: Color(0xFF4D7C0F),
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFECFCCB),
    onSecondaryContainer: Color(0xFF365314),
    tertiary: Color(0xFF0369A1),
    onTertiary: Colors.white,
    error: Color(0xFFB42318),
    onError: Colors.white,
    surface: Color(0xFFF8FAFC),
    onSurface: Color(0xFF0B0F17),
    surfaceDim: Color(0xFFE2E8F0),
    surfaceBright: Colors.white,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Color(0xFFF1F5F9),
    surfaceContainer: Color(0xFFEFF4F8),
    surfaceContainerHigh: Color(0xFFE2E8F0),
    surfaceContainerHighest: Color(0xFFCBD5E1),
    outline: Color(0xFF64748B),
    outlineVariant: Color(0xFFCBD5E1),
    inverseSurface: Color(0xFF1E293B),
    onInverseSurface: Color(0xFFF8FAFC),
    inversePrimary: electricCyan,
  );
}
