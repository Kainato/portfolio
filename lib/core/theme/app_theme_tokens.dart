import 'package:flutter/material.dart';

@immutable
class PortfolioThemeTokens extends ThemeExtension<PortfolioThemeTokens> {
  const PortfolioThemeTokens({
    required this.gridLine,
    required this.ambientGlow,
    required this.codeComment,
    required this.codeKeyword,
    required this.codeString,
    required this.codeNumber,
    required this.codeIdentifier,
    required this.success,
  });

  final Color gridLine;
  final Color ambientGlow;
  final Color codeComment;
  final Color codeKeyword;
  final Color codeString;
  final Color codeNumber;
  final Color codeIdentifier;
  final Color success;

  @override
  PortfolioThemeTokens copyWith({
    Color? gridLine,
    Color? ambientGlow,
    Color? codeComment,
    Color? codeKeyword,
    Color? codeString,
    Color? codeNumber,
    Color? codeIdentifier,
    Color? success,
  }) =>
      PortfolioThemeTokens(
        gridLine: gridLine ?? this.gridLine,
        ambientGlow: ambientGlow ?? this.ambientGlow,
        codeComment: codeComment ?? this.codeComment,
        codeKeyword: codeKeyword ?? this.codeKeyword,
        codeString: codeString ?? this.codeString,
        codeNumber: codeNumber ?? this.codeNumber,
        codeIdentifier: codeIdentifier ?? this.codeIdentifier,
        success: success ?? this.success,
      );

  @override
  PortfolioThemeTokens lerp(
    covariant ThemeExtension<PortfolioThemeTokens>? other,
    double t,
  ) {
    if (other is! PortfolioThemeTokens) return this;
    return PortfolioThemeTokens(
      gridLine: Color.lerp(gridLine, other.gridLine, t)!,
      ambientGlow: Color.lerp(ambientGlow, other.ambientGlow, t)!,
      codeComment: Color.lerp(codeComment, other.codeComment, t)!,
      codeKeyword: Color.lerp(codeKeyword, other.codeKeyword, t)!,
      codeString: Color.lerp(codeString, other.codeString, t)!,
      codeNumber: Color.lerp(codeNumber, other.codeNumber, t)!,
      codeIdentifier: Color.lerp(codeIdentifier, other.codeIdentifier, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }
}
