import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/helpers/section_labels.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/section_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_shell_navigation.dart';
import 'package:material_ui/material_ui.dart';

class MobileSectionPage extends ConsumerWidget {
  const MobileSectionPage({
    super.key,
    required this.profile,
    required this.section,
  });

  final CvProfile profile;
  final HudSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale, ref.watch(cvEnTranslationsProvider));
    final colors = context.hudColors;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FluxoBrandHeader(compact: true),
            const SizedBox(width: HudTokens.gutterSm),
            Flexible(child: Text(sectionLabel(strings, section))),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: strings.backToHub,
        ),
        actions: [
          IconButton(
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              isDarkFor(
                    ref.watch(themeModeProvider),
                    MediaQuery.platformBrightnessOf(context),
                  )
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HudTokens.gutterMd),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(HudTokens.radiusMd),
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(HudTokens.gutterMd),
              child: AnimatedSwitcher(
                duration: HudTokens.surfaceEnterDuration,
                switchInCurve: HudTokens.surfaceEnterCurve,
                switchOutCurve: HudTokens.surfaceExitCurve,
                child: KeyedSubtree(
                  key: ValueKey(section),
                  child: SectionPanel(
                    profile: profile,
                    section: section,
                    isMobile: true,
                    onViewProjects: section == HudSection.profile
                        ? () {
                            ref
                                .read(selectedSectionProvider.notifier)
                                .select(HudSection.projects);
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => MobileSectionPage(
                                  profile: profile,
                                  section: HudSection.projects,
                                ),
                              ),
                            );
                          }
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
