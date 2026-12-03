import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'core/localization/app_locale.dart';
import 'core/theme/hud_theme.dart';
import 'core/theme/hud_tokens.dart';
import 'features/portfolio/domain/entities/cv_profile.dart';
import 'features/portfolio/presentation/providers/portfolio_providers.dart';

void main() {
  runApp(const ProviderScope(child: KainatoPortfolioApp()));
}

/// Root widget for Caio Calado's Aincrad HUD Portfolio.
class KainatoPortfolioApp extends StatelessWidget {
  const KainatoPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const _KainatoPortfolioRoot();
  }
}

class _KainatoPortfolioRoot extends ConsumerWidget {
  const _KainatoPortfolioRoot();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp(
      title: 'Caio Calado — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: HudTheme.light,
      darkTheme: HudTheme.dark,
      themeMode: themeMode,
      home: const PortfolioShellPage(),
    );
  }
}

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
                return _MobileStartHub(profile: profile);
              }
              return _DesktopHudShell(profile: profile);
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

class _DesktopHudShell extends ConsumerStatefulWidget {
  const _DesktopHudShell({required this.profile});

  final CvProfile profile;

  @override
  ConsumerState<_DesktopHudShell> createState() => _DesktopHudShellState();
}

class _DesktopHudShellState extends ConsumerState<_DesktopHudShell> {
  final ScrollController _scrollController = ScrollController();
  late final Map<HudSection, GlobalKey> _sectionKeys = {
    HudSection.profile: GlobalKey(),
    HudSection.quests: GlobalKey(),
    HudSection.projects: GlobalKey(),
    HudSection.skills: GlobalKey(),
  };

  HudSection _activeQuickLink = HudSection.profile;

  Future<void> _scrollToSection(HudSection section) async {
    if (!mounted) return;
    setState(() => _activeQuickLink = section);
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
    final strings = HudStrings(locale);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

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
                    final compact = constraints.maxWidth < 980;
                    return Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const CircleAvatar(
                                radius: 22,
                                backgroundImage: AssetImage(
                                  'assets/home/caio_portrait.jpg',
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
                                        _HudPill(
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
                        _ThemeToggle(isDark: isDark),
                        const SizedBox(width: HudTokens.gutterSm),
                        _LanguageToggle(locale: locale),
                        const SizedBox(width: HudTokens.gutterSm),
                        Tooltip(
                          message: strings.contactCta,
                          child: FilledButton.tonal(
                            onPressed: () =>
                                _launchMail(widget.profile.contact.email),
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
                        (section) => _DesktopTabButton(
                          section: section,
                          selected: _activeQuickLink == section,
                          label: _sectionLabel(strings, section),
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
                    _DesktopSectionBlock(
                      key: _sectionKeys[HudSection.profile],
                      child: _SectionPanel(
                        profile: widget.profile,
                        section: HudSection.profile,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    _DesktopSectionBlock(
                      key: _sectionKeys[HudSection.quests],
                      child: _SectionPanel(
                        profile: widget.profile,
                        section: HudSection.quests,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    _DesktopSectionBlock(
                      key: _sectionKeys[HudSection.projects],
                      child: _SectionPanel(
                        profile: widget.profile,
                        section: HudSection.projects,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterLg),
                    _DesktopSectionBlock(
                      key: _sectionKeys[HudSection.skills],
                      child: _SectionPanel(
                        profile: widget.profile,
                        section: HudSection.skills,
                        isMobile: false,
                      ),
                    ),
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

class _MobileStartHub extends ConsumerWidget {
  const _MobileStartHub({required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HudTokens.gutterMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'LINK START',
                    style: text.headlineLgMobile.copyWith(
                      color: colors.primary,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                _CompactIconButton(
                  key: const ValueKey('mobile-theme-toggle'),
                  icon: isDark ? Icons.dark_mode : Icons.light_mode,
                  onPressed: () =>
                      ref.read(themeModeProvider.notifier).toggle(),
                  tooltip: strings.pick('Alternar tema', 'Toggle theme'),
                ),
                const SizedBox(width: HudTokens.gutterXs),
                _CompactLocaleButton(locale: locale),
              ],
            ),
            const SizedBox(height: HudTokens.gutterMd),
            _MobilePlayerCard(profile: profile),
            const SizedBox(height: HudTokens.gutterMd),
            Expanded(
              child: ListView(
                children: HudSection.values
                    .map(
                      (section) => Padding(
                        padding: const EdgeInsets.only(
                          bottom: HudTokens.gutterSm,
                        ),
                        child: _MobilePortalTile(
                          label: _portalLabel(strings, section),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => _MobileSectionPage(
                                  profile: profile,
                                  section: section,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: HudTokens.gutterSm),
            FilledButton(
              onPressed: () => _launchMail(profile.contact.email),
              child: Text(strings.contactCaioCta),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileSectionPage extends ConsumerWidget {
  const _MobileSectionPage({required this.profile, required this.section});

  final CvProfile profile;
  final HudSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale);
    final colors = context.hudColors;

    return Scaffold(
      appBar: AppBar(
        title: Text(_sectionLabel(strings, section)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: strings.backToHub,
        ),
        actions: [
          IconButton(
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              ref.watch(themeModeProvider) == ThemeMode.dark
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
                  child: _SectionPanel(
                    profile: profile,
                    section: section,
                    isMobile: true,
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

class _SectionPanel extends ConsumerWidget {
  const _SectionPanel({
    required this.profile,
    required this.section,
    required this.isMobile,
  });

  final CvProfile profile;
  final HudSection section;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    switch (section) {
      case HudSection.profile:
        return _ProfilePanel(profile: profile, isMobile: isMobile);
      case HudSection.quests:
        return _QuestsPanel(profile: profile, isMobile: isMobile);
      case HudSection.projects:
        return _ProjectsPanel(profile: profile, isMobile: isMobile);
      case HudSection.skills:
        return _SkillsPanel(profile: profile, isMobile: isMobile);
    }
  }
}

class _ProfilePanel extends ConsumerWidget {
  const _ProfilePanel({required this.profile, required this.isMobile});

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    final titleStyle = text.titleLg.copyWith(color: colors.primary);
    final stackCategory = profile.technicalSkills.firstWhere(
      (skill) => skill.category.toLowerCase().contains('arquitetura'),
      orElse: () => const CvSkillCategory(category: 'Arquitetura', items: []),
    );
    final coreStack = stackCategory.items.isNotEmpty
        ? stackCategory.items.take(3).join(' • ')
        : 'Flutter • Riverpod • Clean Architecture';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.pick('PLAYER DOSSIER', 'PLAYER DOSSIER'),
          style: titleStyle,
        ),
        const SizedBox(height: HudTokens.gutterSm),
        LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 860;
            if (compact) {
              return Column(
                children: [
                  _HeroDossierCard(profile: profile),
                  const SizedBox(height: HudTokens.gutterSm),
                  _StatusDossierCard(
                    profile: profile,
                    coreStack: coreStack,
                    isMobile: true,
                  ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _HeroDossierCard(profile: profile)),
                const SizedBox(width: HudTokens.gutterSm),
                Expanded(
                  flex: 2,
                  child: _StatusDossierCard(
                    profile: profile,
                    coreStack: coreStack,
                    isMobile: false,
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: HudTokens.gutterMd),
        Text(strings.softSkillsHeading, style: titleStyle),
        const SizedBox(height: HudTokens.gutterSm),
        ...profile.softSkills.map(
          (skill) => Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: _InfoCard(
              title: strings.translateCvText(skill.title),
              body: strings.translateCvText(skill.description),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuestsPanel extends ConsumerWidget {
  const _QuestsPanel({required this.profile, required this.isMobile});

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.questLogTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterXs),
        Text(
          strings.missionsCleared(profile.experiences.length),
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        ...profile.experiences.asMap().entries.map((entry) {
          final index = entry.key;
          final exp = entry.value;
          final tags = _buildExperienceTags(exp);
          return Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: _QuestLogCard(
              order: index + 1,
              isActive: exp.isActive,
              title:
                  '${strings.translateCvText(exp.role)} • ${strings.translateCvText(exp.company)}',
              period: strings.translateCvText(exp.period),
              tags: tags,
              bullets: exp.bullets.map(strings.translateCvText).toList(),
              maxBullets: isMobile ? 3 : 5,
            ),
          );
        }),
      ],
    );
  }
}

class _ProjectsPanel extends ConsumerWidget {
  const _ProjectsPanel({required this.profile, required this.isMobile});

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));
    final projects = profile.projects.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.inventoryTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterXs),
        Text(
          strings.equippedItems(projects.length),
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = width >= 980
                ? 3
                : width >= 640
                ? 2
                : 1;

            return GridView.builder(
              itemCount: projects.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: HudTokens.gutterSm,
                crossAxisSpacing: HudTokens.gutterSm,
                childAspectRatio: crossAxisCount == 1 ? 1.65 : 1.15,
              ),
              itemBuilder: (context, index) {
                final project = projects[index];
                return _InventoryCard(
                  title: strings.translateCvText(project.title),
                  stack: strings.translateCvText(project.stack),
                  summary: strings.translateCvText(project.summary),
                  bullets: project.bullets
                      .take(2)
                      .map(strings.translateCvText)
                      .toList(),
                  actionLabel: strings.projectActionLabel(
                    project.url,
                    project.title,
                  ),
                  onTap: project.url.isNotEmpty
                      ? () => _launchExternal(project.url)
                      : null,
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _SkillsPanel extends ConsumerWidget {
  const _SkillsPanel({required this.profile, required this.isMobile});

  final CvProfile profile;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));
    final management = profile.technicalSkills
        .where(
          (category) =>
              category.category.toLowerCase().contains('gest') ||
              category.category.toLowerCase().contains('metod'),
        )
        .expand((category) => category.items)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.skillTreeTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = width >= 1000
                ? 3
                : width >= 640
                ? 2
                : 1;
            final cards = [
              _InfoCard(
                title: strings.techStackCardTitle,
                body: profile.technicalSkills
                    .take(6)
                    .map(
                      (skill) =>
                          '• ${strings.translateCvText(skill.category)}: ${skill.items.take(4).map(strings.translateCvText).join(', ')}',
                    )
                    .join('\n'),
              ),
              _InfoCard(
                title: strings.educationCardTitle,
                body: [
                  ...profile.education.map(
                    (e) => '• ${strings.translateCvText(e.rawText)}',
                  ),
                  ...profile.certificationGroups.map(
                    (group) =>
                        '• ${strings.translateCvText(group.title)} (${group.items.length})',
                  ),
                ].join('\n'),
              ),
              _InfoCard(
                title: strings.languagesCardTitle,
                body: [
                  ...profile.languages.map(
                    (lang) =>
                        '• ${strings.translateCvText(lang.name)}: ${strings.translateCvText(lang.level)}',
                  ),
                  if (management.isNotEmpty) ...[
                    '• ${strings.pick('Gestão', 'Management')}: ${management.map(strings.translateCvText).join(', ')}',
                  ],
                ].join('\n'),
              ),
            ];

            return GridView.builder(
              itemCount: cards.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: HudTokens.gutterSm,
                crossAxisSpacing: HudTokens.gutterSm,
                childAspectRatio: crossAxisCount == 1 ? 2.4 : 1.05,
              ),
              itemBuilder: (context, index) => cards[index],
            );
          },
        ),
      ],
    );
  }
}

class _HeroDossierCard extends ConsumerWidget {
  const _HeroDossierCard({required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 34,
                backgroundImage: AssetImage('assets/home/caio_portrait.jpg'),
              ),
              const SizedBox(width: HudTokens.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.fullName,
                      style: text.headlineMd.copyWith(color: colors.onSurface),
                    ),
                    const SizedBox(height: HudTokens.gutterXs),
                    Text(
                      strings.heroSubtitle,
                      style: text.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterSm),
                    _HudPill(text: strings.availabilityBadge),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterMd),
          Text(
            strings.translateCvText(profile.summary),
            style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: HudTokens.gutterMd),
          Text(
            strings.pick('Links Rápidos', 'Quick Links'),
            style: text.titleMd.copyWith(color: colors.primary),
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Wrap(
            spacing: HudTokens.gutterSm,
            runSpacing: HudTokens.gutterSm,
            children: [
              _QuickLinkButton(
                label: 'LinkedIn',
                icon: Icons.badge_outlined,
                onTap: () => _launchExternal(profile.contact.linkedInUrl),
              ),
              _QuickLinkButton(
                label: 'GitHub',
                icon: Icons.code,
                onTap: () => _launchExternal(profile.contact.githubUrl),
              ),
              _QuickLinkButton(
                label: strings.pick('Portfólio', 'Portfolio'),
                icon: Icons.public,
                onTap: () => _launchExternal(profile.contact.portfolioUrl),
              ),
              _QuickLinkButton(
                label: strings.pick('Telefone', 'Phone'),
                icon: Icons.phone,
                onTap: () => _launchPhone(profile.contact.phone),
              ),
              _QuickLinkButton(
                label: 'E-mail',
                icon: Icons.mail_outline,
                onTap: () => _launchMail(profile.contact.email),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusDossierCard extends ConsumerWidget {
  const _StatusDossierCard({
    required this.profile,
    required this.coreStack,
    required this.isMobile,
  });

  final CvProfile profile;
  final String coreStack;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    final stats = [
      (strings.statYearsLabel, profile.metrics.yearsExperience),
      (strings.statDownloadsLabel, profile.metrics.playStoreDownloads),
      (strings.statClinicsLabel, profile.metrics.activeClinics),
      (strings.statProfilesLabel, profile.metrics.activeProfiles),
      ('CORE STACK', coreStack),
    ];

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.playerStatsTitle,
            style: text.titleLg.copyWith(color: colors.primary),
          ),
          const SizedBox(height: HudTokens.gutterSm),
          ...stats.map((item) {
            final isCore = item.$1 == 'CORE STACK';
            return Padding(
              padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
              child: Container(
                padding: const EdgeInsets.all(HudTokens.gutterSm),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HudTokens.radiusSm),
                ),
                child: Row(
                  crossAxisAlignment: isCore
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.$1,
                        style: text.monoSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: HudTokens.gutterSm),
                    Expanded(
                      flex: isCore ? 5 : 3,
                      child: Text(
                        item.$2,
                        style: (isCore ? text.bodySm : text.titleMd).copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _QuickLinkButton extends StatelessWidget {
  const _QuickLinkButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterSm,
          vertical: HudTokens.gutterSm,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: colors.primary),
            const SizedBox(width: HudTokens.gutterXs),
            Text(label, style: text.labelMd.copyWith(color: colors.onSurface)),
          ],
        ),
      ),
    );
  }
}

class _QuestLogCard extends ConsumerWidget {
  const _QuestLogCard({
    required this.order,
    required this.isActive,
    required this.title,
    required this.period,
    required this.tags,
    required this.bullets,
    required this.maxBullets,
  });

  final int order;
  final bool isActive;
  final String title;
  final String period;
  final List<String> tags;
  final List<String> bullets;
  final int maxBullets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: isActive
            ? colors.surfaceContainerHigh
            : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(
          color: isActive ? colors.primary : colors.outlineVariant,
          width: isActive ? 1.4 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _HudPill(
                text: isActive
                    ? strings.pick('ACTIVE QUEST', 'ACTIVE QUEST')
                    : strings.pick('QUEST CLEARED', 'QUEST CLEARED'),
              ),
              const SizedBox(width: HudTokens.gutterSm),
              Text(
                '#$order',
                style: text.monoSm.copyWith(color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Text(title, style: text.titleMd.copyWith(color: colors.onSurface)),
          const SizedBox(height: HudTokens.gutterXs),
          Text(
            period,
            style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
          ),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: HudTokens.gutterSm),
            Wrap(
              spacing: HudTokens.gutterXs,
              runSpacing: HudTokens.gutterXs,
              children: tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HudTokens.gutterSm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
                      ),
                      child: Text(
                        tag,
                        style: text.monoSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: HudTokens.gutterSm),
          ...bullets
              .take(maxBullets)
              .map(
                (bullet) => Padding(
                  padding: const EdgeInsets.only(bottom: HudTokens.gutterXs),
                  child: Text(
                    '• $bullet',
                    style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _InventoryCard extends StatelessWidget {
  const _InventoryCard({
    required this.title,
    required this.stack,
    required this.summary,
    required this.bullets,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String stack;
  final String summary;
  final List<String> bullets;
  final String actionLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: HudTokens.gutterXs),
          Text(stack, style: text.monoSm.copyWith(color: colors.primary)),
          const SizedBox(height: HudTokens.gutterSm),
          Text(
            summary,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
          ),
          if (bullets.isNotEmpty) ...[
            const SizedBox(height: HudTokens.gutterSm),
            ...bullets.map(
              (bullet) => Padding(
                padding: const EdgeInsets.only(bottom: HudTokens.gutterXs),
                child: Text(
                  '• $bullet',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            ),
          ],
          const Spacer(),
          if (onTap != null)
            Align(
              alignment: Alignment.bottomRight,
              child: OutlinedButton.icon(
                onPressed: onTap,
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(actionLabel),
              ),
            ),
        ],
      ),
    );
  }
}

List<String> _buildExperienceTags(CvExperience exp) {
  final source = '${exp.role} ${exp.company} ${exp.bullets.join(' ')}'
      .toLowerCase();
  final tags = <String>[];

  void match(String key, String tag) {
    if (source.contains(key) && !tags.contains(tag)) {
      tags.add(tag);
    }
  }

  match('flutter', 'Flutter');
  match('dart', 'Dart');
  match('riverpod', 'Riverpod');
  match('mobx', 'MobX');
  match('provider', 'Provider');
  match('getx', 'GetX');
  match('dio', 'Dio');
  match('laravel', 'Laravel');
  match('filament', 'Filament');
  match('docker', 'Docker');
  match('firebase', 'Firebase');
  match('jira', 'Jira');
  match('scrum', 'Scrum');
  match('kanban', 'Kanban');
  match('github actions', 'CI/CD');

  return tags.take(5).toList();
}

class _ThemeToggle extends ConsumerWidget {
  const _ThemeToggle({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SegmentedFrame(
      children: [
        _SegmentButton(
          key: const ValueKey('theme-light'),
          label: 'LIGHT',
          selected: !isDark,
          onTap: () =>
              ref.read(themeModeProvider.notifier).setMode(ThemeMode.light),
        ),
        _SegmentButton(
          key: const ValueKey('theme-dark'),
          label: 'DARK',
          selected: isDark,
          onTap: () =>
              ref.read(themeModeProvider.notifier).setMode(ThemeMode.dark),
        ),
      ],
    );
  }
}

class _LanguageToggle extends ConsumerWidget {
  const _LanguageToggle({required this.locale});

  final AppLocale locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SegmentedFrame(
      children: [
        _SegmentButton(
          key: const ValueKey('lang-pt'),
          label: 'PT',
          selected: locale == AppLocale.pt,
          onTap: () =>
              ref.read(localeProvider.notifier).setLocale(AppLocale.pt),
        ),
        _SegmentButton(
          key: const ValueKey('lang-en'),
          label: 'EN',
          selected: locale == AppLocale.en,
          onTap: () =>
              ref.read(localeProvider.notifier).setLocale(AppLocale.en),
        ),
      ],
    );
  }
}

class _DesktopTabButton extends ConsumerWidget {
  const _DesktopTabButton({
    required this.section,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final HudSection section;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;

    return InkWell(
      key: ValueKey('desktop-tab-${section.name}'),
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: AnimatedContainer(
        duration: HudTokens.stateChangeDuration,
        curve: HudTokens.stateChangeCurve,
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterMd,
          vertical: HudTokens.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: text.labelLg.copyWith(
            color: selected ? colors.onPrimary : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _DesktopSectionBlock extends StatelessWidget {
  const _DesktopSectionBlock({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: child,
    );
  }
}

class _SegmentedFrame extends StatelessWidget {
  const _SegmentedFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    return InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: AnimatedContainer(
        duration: HudTokens.stateChangeDuration,
        curve: HudTokens.stateChangeCurve,
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterSm,
          vertical: HudTokens.gutterXs,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
        ),
        child: Text(
          label,
          style: text.monoSm.copyWith(
            color: selected ? colors.onPrimary : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _HudPill extends StatelessWidget {
  const _HudPill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final typography = context.hudText;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HudTokens.gutterSm,
        vertical: HudTokens.gutterXs,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      ),
      child: Text(
        text,
        style: typography.monoSm.copyWith(color: colors.onPrimaryContainer),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterSm),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value, style: text.titleLg.copyWith(color: colors.onSurface)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleMd.copyWith(color: colors.onSurface)),
          const SizedBox(height: HudTokens.gutterSm),
          Text(
            body,
            style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _MobilePlayerCard extends ConsumerWidget {
  const _MobilePlayerCard({required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(ref.watch(localeProvider));

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(HudTokens.radiusMd),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage('assets/home/caio_portrait.jpg'),
              ),
              const SizedBox(width: HudTokens.gutterSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CAIO CALADO',
                      style: text.titleLg.copyWith(color: colors.onSurface),
                    ),
                    Text(
                      profile.metrics.levelBadge,
                      style: text.monoSm.copyWith(color: colors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  label: strings.statYearsLabel,
                  value: profile.metrics.yearsExperience,
                ),
              ),
              const SizedBox(width: HudTokens.gutterXs),
              Expanded(
                child: _StatTile(
                  label: strings.statDownloadsLabel,
                  value: profile.metrics.playStoreDownloads,
                ),
              ),
              const SizedBox(width: HudTokens.gutterXs),
              Expanded(
                child: _StatTile(
                  label: strings.clinicsShortLabel,
                  value: profile.metrics.activeClinics,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MobilePortalTile extends StatelessWidget {
  const _MobilePortalTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return InkWell(
      key: ValueKey('mobile-portal-$label'),
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterMd,
          vertical: HudTokens.gutterMd,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: text.labelLg.copyWith(color: colors.onSurface),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactIconButton extends StatelessWidget {
  const _CompactIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final control = InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      onTap: onPressed,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.all(HudTokens.gutterXs),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Icon(icon, size: 18),
      ),
    );
    if (tooltip == null) return control;
    return Tooltip(message: tooltip!, child: control);
  }
}

class _CompactLocaleButton extends ConsumerWidget {
  const _CompactLocaleButton({required this.locale});

  final AppLocale locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;

    return InkWell(
      key: const ValueKey('mobile-locale-toggle'),
      onTap: () {
        final next = locale == AppLocale.pt ? AppLocale.en : AppLocale.pt;
        ref.read(localeProvider.notifier).setLocale(next);
      },
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterSm,
          vertical: HudTokens.gutterXs,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Text(
          locale.code,
          style: text.monoSm.copyWith(color: colors.onSurface),
        ),
      ),
    );
  }
}

String _sectionLabel(HudStrings strings, HudSection section) {
  switch (section) {
    case HudSection.profile:
      return strings.tabProfile;
    case HudSection.quests:
      return strings.tabQuests;
    case HudSection.projects:
      return strings.tabProjects;
    case HudSection.skills:
      return strings.tabSkills;
  }
}

String _portalLabel(HudStrings strings, HudSection section) {
  switch (section) {
    case HudSection.profile:
      return strings.portalProfile;
    case HudSection.quests:
      return strings.portalQuests;
    case HudSection.projects:
      return strings.portalProjects;
    case HudSection.skills:
      return strings.portalSkills;
  }
}

Future<void> _launchMail(String email) async {
  final uri = Uri(scheme: 'mailto', path: email);
  await launchUrl(uri);
}

Future<void> _launchPhone(String rawPhone) async {
  final digits = rawPhone.replaceAll(RegExp(r'[^0-9+]'), '');
  if (digits.isEmpty) return;
  final uri = Uri(scheme: 'tel', path: digits);
  await launchUrl(uri);
}

Future<void> _launchExternal(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
