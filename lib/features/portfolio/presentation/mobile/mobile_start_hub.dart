import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/external_links/launch_feedback.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/helpers/section_labels.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/mobile/mobile_section_page.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_shell_navigation.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_controls.dart';
import 'package:material_ui/material_ui.dart';

class MobileStartHub extends ConsumerWidget {
  const MobileStartHub({super.key, required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale, ref.watch(cvEnTranslationsProvider));
    final isDark = isDarkFor(
      ref.watch(themeModeProvider),
      MediaQuery.platformBrightnessOf(context),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HudTokens.gutterMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(child: FluxoBrandHeader(compact: true)),
                CompactIconButton(
                  key: const ValueKey('mobile-theme-toggle'),
                  icon: isDark ? Icons.dark_mode : Icons.light_mode,
                  onPressed: () =>
                      ref.read(themeModeProvider.notifier).toggle(),
                  tooltip: strings.toggleThemeTooltip,
                ),
                const SizedBox(width: HudTokens.gutterXs),
                CompactLocaleButton(locale: locale),
              ],
            ),
            const SizedBox(height: HudTokens.gutterSm),
            FluxoDestinationNav(
              compact: true,
              active: ShellDestination.inicio,
              onSelected: (destination) {
                final section = switch (destination) {
                  ShellDestination.inicio => HudSection.profile,
                  ShellDestination.projetos => HudSection.projects,
                  ShellDestination.servicos => HudSection.skills,
                };
                ref.read(selectedSectionProvider.notifier).select(section);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        MobileSectionPage(profile: profile, section: section),
                  ),
                );
              },
            ),
            const SizedBox(height: HudTokens.gutterMd),
            MobilePlayerCard(profile: profile),
            const SizedBox(height: HudTokens.gutterMd),
            ...HudSection.values.map(
              (section) => Padding(
                padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
                child: MobilePortalTile(
                  label: portalLabel(strings, section),
                  onTap: () {
                    ref.read(selectedSectionProvider.notifier).select(section);
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MobileSectionPage(
                          profile: profile,
                          section: section,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: HudTokens.gutterSm),
            FilledButton(
              onPressed: () => launchWithFeedback(
                context,
                () => launchMail(profile.contact.email),
              ),
              child: Text(strings.contactCaioCta),
            ),
            const SizedBox(height: HudTokens.gutterSm),
            FluxoShellFooter(profile: profile, compact: true),
          ],
        ),
      ),
    );
  }
}
