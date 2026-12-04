import 'package:material_ui/material_ui.dart';

/// Typography scale matching the HTML Tailwind config:
/// - Rajdhani for display & headline tokens
/// - Inter for title, body & label tokens
/// - JetBrains Mono for technical/numeric mono tokens
@immutable
class HudTypography extends ThemeExtension<HudTypography> {
  const HudTypography({
    required this.displayLg,
    required this.displayLgMobile,
    required this.headlineLg,
    required this.headlineLgMobile,
    required this.headlineMd,
    required this.titleLg,
    required this.titleMd,
    required this.bodyLg,
    required this.bodyMd,
    required this.bodySm,
    required this.labelLg,
    required this.labelMd,
    required this.labelSm,
    required this.monoMd,
    required this.monoSm,
  });

  final TextStyle displayLg;
  final TextStyle displayLgMobile;
  final TextStyle headlineLg;
  final TextStyle headlineLgMobile;
  final TextStyle headlineMd;
  final TextStyle titleLg;
  final TextStyle titleMd;
  final TextStyle bodyLg;
  final TextStyle bodyMd;
  final TextStyle bodySm;
  final TextStyle labelLg;
  final TextStyle labelMd;
  final TextStyle labelSm;
  final TextStyle monoMd;
  final TextStyle monoSm;

  factory HudTypography.fromColors({
    required Color onSurface,
    required Color onSurfaceVariant,
  }) {
    return HudTypography(
      displayLg: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 44,
        height: 48 / 44,
        letterSpacing: -0.5,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      displayLgMobile: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 30,
        height: 34 / 30,
        letterSpacing: -0.25,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineLg: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 32,
        height: 36 / 32,
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineLgMobile: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 24,
        height: 28 / 24,
        letterSpacing: 0,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      headlineMd: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 22,
        height: 28 / 22,
        letterSpacing: 0.25,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      titleLg: TextStyle(
        fontFamily: 'Rajdhani',
        fontSize: 18,
        height: 24 / 18,
        letterSpacing: 0.25,
        fontWeight: FontWeight.w700,
        color: onSurface,
      ),
      titleMd: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        height: 22 / 16,
        letterSpacing: 0,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      bodyLg: TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        height: 24 / 16,
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
        color: onSurfaceVariant,
      ),
      bodyMd: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        height: 21 / 14,
        letterSpacing: 0,
        fontWeight: FontWeight.w400,
        color: onSurfaceVariant,
      ),
      bodySm: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        height: 18 / 12,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w400,
        color: onSurfaceVariant,
      ),
      labelLg: TextStyle(
        fontFamily: 'Inter',
        fontSize: 14,
        height: 20 / 14,
        letterSpacing: 0.1,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      labelMd: TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.25,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      labelSm: TextStyle(
        fontFamily: 'Inter',
        fontSize: 11,
        height: 14 / 11,
        letterSpacing: 0.4,
        fontWeight: FontWeight.w600,
        color: onSurface,
      ),
      monoMd: TextStyle(
        fontFamily: 'JetBrainsMono',
        fontSize: 13,
        height: 18 / 13,
        letterSpacing: 0,
        fontWeight: FontWeight.w500,
        color: onSurfaceVariant,
      ),
      monoSm: TextStyle(
        fontFamily: 'JetBrainsMono',
        fontSize: 11,
        height: 16 / 11,
        letterSpacing: 0.25,
        fontWeight: FontWeight.w500,
        color: onSurfaceVariant,
      ),
    );
  }

  @override
  HudTypography copyWith({
    TextStyle? displayLg,
    TextStyle? displayLgMobile,
    TextStyle? headlineLg,
    TextStyle? headlineLgMobile,
    TextStyle? headlineMd,
    TextStyle? titleLg,
    TextStyle? titleMd,
    TextStyle? bodyLg,
    TextStyle? bodyMd,
    TextStyle? bodySm,
    TextStyle? labelLg,
    TextStyle? labelMd,
    TextStyle? labelSm,
    TextStyle? monoMd,
    TextStyle? monoSm,
  }) {
    return HudTypography(
      displayLg: displayLg ?? this.displayLg,
      displayLgMobile: displayLgMobile ?? this.displayLgMobile,
      headlineLg: headlineLg ?? this.headlineLg,
      headlineLgMobile: headlineLgMobile ?? this.headlineLgMobile,
      headlineMd: headlineMd ?? this.headlineMd,
      titleLg: titleLg ?? this.titleLg,
      titleMd: titleMd ?? this.titleMd,
      bodyLg: bodyLg ?? this.bodyLg,
      bodyMd: bodyMd ?? this.bodyMd,
      bodySm: bodySm ?? this.bodySm,
      labelLg: labelLg ?? this.labelLg,
      labelMd: labelMd ?? this.labelMd,
      labelSm: labelSm ?? this.labelSm,
      monoMd: monoMd ?? this.monoMd,
      monoSm: monoSm ?? this.monoSm,
    );
  }

  @override
  HudTypography lerp(covariant ThemeExtension<HudTypography>? other, double t) {
    if (other is! HudTypography) return this;
    return HudTypography(
      displayLg: TextStyle.lerp(displayLg, other.displayLg, t)!,
      displayLgMobile: TextStyle.lerp(
        displayLgMobile,
        other.displayLgMobile,
        t,
      )!,
      headlineLg: TextStyle.lerp(headlineLg, other.headlineLg, t)!,
      headlineLgMobile: TextStyle.lerp(
        headlineLgMobile,
        other.headlineLgMobile,
        t,
      )!,
      headlineMd: TextStyle.lerp(headlineMd, other.headlineMd, t)!,
      titleLg: TextStyle.lerp(titleLg, other.titleLg, t)!,
      titleMd: TextStyle.lerp(titleMd, other.titleMd, t)!,
      bodyLg: TextStyle.lerp(bodyLg, other.bodyLg, t)!,
      bodyMd: TextStyle.lerp(bodyMd, other.bodyMd, t)!,
      bodySm: TextStyle.lerp(bodySm, other.bodySm, t)!,
      labelLg: TextStyle.lerp(labelLg, other.labelLg, t)!,
      labelMd: TextStyle.lerp(labelMd, other.labelMd, t)!,
      labelSm: TextStyle.lerp(labelSm, other.labelSm, t)!,
      monoMd: TextStyle.lerp(monoMd, other.monoMd, t)!,
      monoSm: TextStyle.lerp(monoSm, other.monoSm, t)!,
    );
  }
}
