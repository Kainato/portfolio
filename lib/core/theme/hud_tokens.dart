import 'package:flutter/animation.dart';

/// Spacing, radius, layout breakpoint, and motion tokens extracted from the
/// Tailwind configuration of the HTML design prototypes.
abstract final class HudTokens {
  // Spacing (gutter-*)
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 16;
  static const double gutterLg = 24;
  static const double gutterXl = 32;
  static const double section = 48;
  static const double pageMargin = 72;
  static const double pageMarginMobile = 18;
  static const double heroTitleMax = 116;
  static const double brandMarkDefaultSize = 96;

  // Layout constraints & breakpoints
  static const double maxContentWidth = 1200;
  static const double tabletBreakpoint = 768;
  static const double profileCompactBreakpoint = 860;
  static const double shellCompactBreakpoint = 980;
  static const double gridBreakpoint = 980;
  static const double desktopBreakpoint = 1024;

  // Border radii
  static const double radiusSm = 4;
  static const double radiusDefault = 6;
  static const double radiusMd = 8;
  static const double radiusLg = 12;
  static const double radiusXl = 16;

  // Motion durations & curves
  static const Duration stateChangeDuration = Duration(milliseconds: 100);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 220);
  static const Duration surfaceExitDuration = Duration(milliseconds: 150);

  static const Curve stateChangeCurve = Curves.easeOut;
  static const Curve surfaceEnterCurve = Cubic(0.2, 0, 0, 1);
  static const Curve surfaceExitCurve = Cubic(0.3, 0, 1, 1);
}
