import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/desktop/desktop_hud_shell.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/mobile/mobile_start_hub.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';

class PortfolioShellPage extends ConsumerWidget {
  const PortfolioShellPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(cvProfileProvider);

    return Scaffold(
      body: profileAsync.when(
        data: (profile) {
          return LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < HudTokens.tabletBreakpoint) {
                return MobileStartHub(profile: profile);
              }
              return DesktopHudShell(profile: profile);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Padding(
            padding: const EdgeInsets.all(HudTokens.gutterMd),
            child: Text(
              'Falha ao carregar o CV: $error',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
