import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/external_links/launch_feedback.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/panels/section_panel.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_shell_navigation.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_cards.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/hud_controls.dart';
import 'package:material_ui/material_ui.dart';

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

  Future<void> _selectDestination(ShellDestination destination) {
    return switch (destination) {
      ShellDestination.inicio => _scrollToSection(HudSection.profile),
      ShellDestination.projetos => _scrollToSection(HudSection.projects),
      ShellDestination.servicos => _scrollToSection(HudSection.skills),
    };
  }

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
                    final compact = constraints.maxWidth < 1250;
                    final destination = switch (activeSection) {
                      HudSection.projects => ShellDestination.projetos,
                      HudSection.skills => ShellDestination.servicos,
                      HudSection.profile ||
                      HudSection.quests => ShellDestination.inicio,
                    };
                    return Row(
                      children: [
                        const Expanded(child: FluxoBrandHeader()),
                        if (!compact) ...[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                strings.availabilityBadge,
                                style: text.monoSm.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              TextButton(
                                onPressed: () => launchWithFeedback(
                                  context,
                                  () =>
                                      launchMail(widget.profile.contact.email),
                                ),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  widget.profile.contact.email,
                                  style: text.labelMd.copyWith(
                                    color: colors.onSurface,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: HudTokens.gutterLg),
                        ],
                        FluxoDestinationNav(
                          active: destination,
                          compact: compact,
                          onSelected: _selectDestination,
                        ),
                        const SizedBox(width: HudTokens.gutterSm),
                        ThemeToggle(mode: themeMode, compact: compact),
                        const SizedBox(width: HudTokens.gutterSm),
                        LanguageToggle(locale: locale),
                      ],
                    );
                  },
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
                        onViewProjects: () =>
                            _selectDestination(ShellDestination.projetos),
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
                    FluxoShellFooter(profile: widget.profile),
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
