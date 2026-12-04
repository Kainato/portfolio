import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/external_links/launch_feedback.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/legal/presentation/legal_footer.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/helpers/section_labels.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/section_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_controls.dart';

class DesktopHudShell extends ConsumerStatefulWidget {
  const DesktopHudShell({super.key, required this.profile});

  final CvProfile profile;

  @override
  ConsumerState<DesktopHudShell> createState() => _DesktopHudShellState();
}

class _DesktopHudShellState extends ConsumerState<DesktopHudShell> {
  final ScrollController _scrollController = ScrollController();
  late final Map<HudSection, GlobalKey> _sectionKeys = {
    HudSection.profile: GlobalKey(),
    HudSection.quests: GlobalKey(),
    HudSection.projects: GlobalKey(),
    HudSection.skills: GlobalKey(),
  };

  Future<void> _scrollToSection(HudSection section) async {
    if (!mounted) return;
    ref.read(selectedSectionProvider.notifier).select(section);

    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext == null) return;
    await Scrollable.ensureVisible(
      targetContext,
      duration: HudTokens.surfaceEnterDuration,
      curve: HudTokens.surfaceEnterCurve,
      alignment: 0.02,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale, ref.watch(cvEnTranslationsProvider));
    final themeMode = ref.watch(themeModeProvider);
    final activeSection = ref.watch(selectedSectionProvider);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: colors.surfaceContainerLowest,
            border: Border(bottom: BorderSide(color: colors.outlineVariant)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: HudTokens.maxContentWidth,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HudTokens.gutterLg,
                  vertical: HudTokens.gutterMd,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact =
                        constraints.maxWidth < HudTokens.shellCompactBreakpoint;
                    return Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              ExcludeSemantics(
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundImage: AssetImage(
                                    'assets/home/caio_portrait.jpg',
                                  ),
                                ),
                              ),
                              const SizedBox(width: HudTokens.gutterMd),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'CAIO CALADO',
                                      overflow: TextOverflow.ellipsis,
                                      style: text.titleLg.copyWith(
                                        color: colors.onSurface,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: HudTokens.gutterXs),
                                    Row(
                                      children: [
                                        HudPill(
                                          text:
                                              widget.profile.metrics.levelBadge,
                                        ),
                                        const SizedBox(
                                          width: HudTokens.gutterSm,
                                        ),
                                        SizedBox(
                                          width: compact ? 120 : 180,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              HudTokens.radiusSm,
                                            ),
                                            child: LinearProgressIndicator(
                                              minHeight: 8,
                                              value: 1,
                                              backgroundColor:
                                                  colors.surfaceContainerHigh,
                                              color: colors.hpEmerald,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: HudTokens.gutterSm,
                                        ),
                                        Expanded(
                                          child: Text(
                                            'FLUTTER • REMOTE',
                                            overflow: TextOverflow.ellipsis,
                                            style: text.monoSm.copyWith(
                                              color: colors.onSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: HudTokens.gutterSm),
                        ThemeToggle(mode: themeMode, compact: compact),
                        const SizedBox(width: HudTokens.gutterSm),
                        LanguageToggle(locale: locale),
                        const SizedBox(width: HudTokens.gutterSm),
                        Tooltip(
                          message: strings.contactCta,
                          child: FilledButton.tonal(
                            onPressed: () => launchWithFeedback(
                              context,
                              () => launchMail(widget.profile.contact.email),
                            ),
                            child: Text(strings.contactCta),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            border: Border(bottom: BorderSide(color: colors.outlineVariant)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: HudTokens.maxContentWidth,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HudTokens.gutterLg,
                  vertical: HudTokens.gutterSm,
                ),
                child: Wrap(
                  spacing: HudTokens.gutterSm,
                  runSpacing: HudTokens.gutterSm,
                  children: HudSection.values
                      .map(
                        (section) => DesktopTabButton(
                          section: section,
                          selected: activeSection == section,
                          label: sectionLabel(strings, section),
                          onTap: () => _scrollToSection(section),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: const EdgeInsets.all(HudTokens.gutterLg),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: HudTokens.maxContentWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DesktopSectionBlock(
                      key: _sectionKeys[HudSection.profile],
                      child: SectionPanel(
                        profile: widget.profile,
                        section: HudSection.profile,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    DesktopSectionBlock(
                      key: _sectionKeys[HudSection.quests],
                      child: SectionPanel(
                        profile: widget.profile,
                        section: HudSection.quests,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    DesktopSectionBlock(
                      key: _sectionKeys[HudSection.projects],
                      child: SectionPanel(
                        profile: widget.profile,
                        section: HudSection.projects,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    DesktopSectionBlock(
                      key: _sectionKeys[HudSection.skills],
                      child: SectionPanel(
                        profile: widget.profile,
                        section: HudSection.skills,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    LegalFooter(profile: widget.profile),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
