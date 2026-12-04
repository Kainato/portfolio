import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/pages/portfolio_shell_page.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget for Caio Calado's Aincrad HUD Portfolio.
class KainatoPortfolioApp extends ConsumerWidget {
  const KainatoPortfolioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      title: 'Caio Calado — Portfólio de Desenvolvedor Flutter',
      debugShowCheckedModeBanner: false,
      theme: HudTheme.light,
      darkTheme: HudTheme.dark,
      themeMode: themeMode,
      locale: Locale(locale.name),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const SelectionArea(child: PortfolioShellPage()),
    );
  }
}
