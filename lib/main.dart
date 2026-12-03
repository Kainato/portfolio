import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/hud_theme.dart';
import 'core/theme/hud_tokens.dart';

void main() {
  runApp(const ProviderScope(child: KainatoPortfolioApp()));
}

/// Root widget for Caio Calado's Aincrad HUD Portfolio.
class KainatoPortfolioApp extends StatelessWidget {
  const KainatoPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caio Calado — Aincrad HUD Portfolio',
      debugShowCheckedModeBanner: false,
      theme: HudTheme.light,
      darkTheme: HudTheme.dark,
      themeMode: ThemeMode.light,
      home: const _DesignSystemBootstrapScreen(),
    );
  }
}

class _DesignSystemBootstrapScreen extends StatelessWidget {
  const _DesignSystemBootstrapScreen();

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(HudTokens.gutterLg),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Text(
            'CARDINAL SYSTEM — DESIGN SYSTEM READY',
            style: text.titleLg.copyWith(color: colors.primary),
          ),
        ),
      ),
    );
  }
}
