import 'package:flutter/material.dart';

import 'app_theme_tokens.dart';

abstract final class AppShadows {
  static const none = <BoxShadow>[];

  static const cyanGlow = [
    BoxShadow(
      color: Color(0x1F22D3EE),
      blurRadius: 30,
      offset: Offset(0, 8),
    ),
  ];

  static const buttonGlow = [
    BoxShadow(
      color: Color(0x6622D3EE),
      blurRadius: 20,
      spreadRadius: -4,
    ),
  ];

  static const overlay = [
    BoxShadow(
      color: Color(0xB3000000),
      blurRadius: 50,
      offset: Offset(0, 20),
    ),
  ];

  static const phone = [
    BoxShadow(
      color: Color(0x99000000),
      blurRadius: 28,
      offset: Offset(0, 16),
    ),
  ];

  static Color ambientGlow(BuildContext context) =>
      Theme.of(context).extension<PortfolioThemeTokens>()!.ambientGlow;
}
