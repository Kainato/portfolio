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

class _DesktopHudShell extends ConsumerWidget {
  const _DesktopHudShell({required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final locale = ref.watch(localeProvider);
    final strings = HudStrings(locale);
    final selected = ref.watch(selectedSectionProvider);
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
              constraints: const BoxConstraints(maxWidth: HudTokens.maxContentWidth),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HudTokens.gutterLg,
                  vertical: HudTokens.gutterMd,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: HudTokens.gutterMd,
                        runSpacing: HudTokens.gutterSm,
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundImage: AssetImage(
                              'assets/home/caio_portrait.jpg',
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CAIO CALADO',
                                style: text.titleLg.copyWith(
                                  color: colors.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: HudTokens.gutterXs),
                              Row(
                                children: [
                                  _HudPill(text: profile.metrics.levelBadge),
                                  const SizedBox(width: HudTokens.gutterSm),
                                  SizedBox(
                                    width: 180,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        HudTokens.radiusSm,
                                      ),
                                      child: LinearProgressIndicator(
                                        minHeight: 8,
                                        value: 1,
                                        backgroundColor: colors.surfaceContainerHigh,
                                        color: colors.hpEmerald,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: HudTokens.gutterSm),
                                  Text(
                                    'FLUTTER • REMOTE',
                                    style: text.monoSm.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: HudTokens.gutterMd),
                    _ThemeToggle(isDark: isDark),
                    const SizedBox(width: HudTokens.gutterSm),
                    _LanguageToggle(locale: locale),
                    const SizedBox(width: HudTokens.gutterSm),
                    FilledButton.tonal(
                      onPressed: () => _launchMail(profile.contact.email),
                      child: Text(strings.contactCta),
                    ),
                  ],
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
              constraints: const BoxConstraints(maxWidth: HudTokens.maxContentWidth),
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
                          selected: selected == section,
                          label: _sectionLabel(strings, section),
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
            padding: const EdgeInsets.all(HudTokens.gutterLg),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: HudTokens.maxContentWidth),
                child: _SectionPanel(
                  profile: profile,
                  section: selected,
                  isMobile: false,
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
                  icon: isDark ? Icons.dark_mode : Icons.light_mode,
                  onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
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
                        padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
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
  const _MobileSectionPage({
    required this.profile,
    required this.section,
  });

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
              child: _SectionPanel(profile: profile, section: section, isMobile: true),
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

    final stats = [
      (strings.statYearsLabel, profile.metrics.yearsExperience),
      (strings.statDownloadsLabel, profile.metrics.playStoreDownloads),
      (strings.statClinicsLabel, profile.metrics.activeClinics),
      (strings.statProfilesLabel, profile.metrics.activeProfiles),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 30,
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
                    style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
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
          strings.playerStatsTitle,
          style: text.titleLg.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterSm),
        GridView.builder(
          itemCount: stats.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isMobile ? 2 : 4,
            crossAxisSpacing: HudTokens.gutterSm,
            mainAxisSpacing: HudTokens.gutterSm,
            childAspectRatio: 2,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];
            return _StatTile(label: item.$1, value: item.$2);
          },
        ),
        const SizedBox(height: HudTokens.gutterMd),
        Text(
          strings.softSkillsHeading,
          style: text.titleLg.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterSm),
        ...profile.softSkills.take(3).map(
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
        ...profile.experiences.map(
          (exp) => Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: _InfoCard(
              title:
                  '${strings.translateCvText(exp.role)} • ${strings.translateCvText(exp.company)}',
              subtitle: strings.translateCvText(exp.period),
              body: exp.bullets
                  .take(isMobile ? 2 : 3)
                  .map(strings.translateCvText)
                  .join('\n• ')
                  .replaceFirstMapped(RegExp(r'^'), (_) => '• '),
            ),
          ),
        ),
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.inventoryTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterXs),
        Text(
          strings.equippedItems(profile.projects.length),
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        ...profile.projects.map(
          (project) => Padding(
            padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
            child: _InfoCard(
              title: strings.translateCvText(project.title),
              subtitle: strings.translateCvText(project.stack),
              body: strings.translateCvText(project.summary),
              trailing: project.url.isNotEmpty
                  ? OutlinedButton(
                      onPressed: () => _launchExternal(project.url),
                      child: Text(strings.projectActionLabel(project.url, project.title)),
                    )
                  : null,
            ),
          ),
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.skillTreeTitle,
          style: text.headlineMd.copyWith(color: colors.primary),
        ),
        const SizedBox(height: HudTokens.gutterMd),
        _InfoCard(
          title: strings.techStackCardTitle,
          body: profile.technicalSkills
              .take(4)
              .map(
                (skill) =>
                    '• ${strings.translateCvText(skill.category)}: ${skill.items.map(strings.translateCvText).join(', ')}',
              )
              .join('\n'),
        ),
        const SizedBox(height: HudTokens.gutterSm),
        _InfoCard(
          title: strings.educationCardTitle,
          body: [
            ...profile.education.map((e) => '• ${strings.translateCvText(e.rawText)}'),
            ...profile.certificationGroups
                .take(2)
                .map((group) => '• ${strings.translateCvText(group.title)}'),
          ].join('\n'),
        ),
        const SizedBox(height: HudTokens.gutterSm),
        _InfoCard(
          title: strings.languagesCardTitle,
          body: profile.languages
              .map(
                (lang) =>
                    '• ${strings.translateCvText(lang.name)}: ${strings.translateCvText(lang.level)}',
              )
              .join('\n'),
        ),
      ],
    );
  }
}

class _ThemeToggle extends ConsumerWidget {
  const _ThemeToggle({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SegmentedFrame(
      children: [
        _SegmentButton(
          label: 'LIGHT',
          selected: !isDark,
          onTap: () => ref.read(themeModeProvider.notifier).setMode(ThemeMode.light),
        ),
        _SegmentButton(
          label: 'DARK',
          selected: isDark,
          onTap: () => ref.read(themeModeProvider.notifier).setMode(ThemeMode.dark),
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
          label: 'PT',
          selected: locale == AppLocale.pt,
          onTap: () => ref.read(localeProvider.notifier).setLocale(AppLocale.pt),
        ),
        _SegmentButton(
          label: 'EN',
          selected: locale == AppLocale.en,
          onTap: () => ref.read(localeProvider.notifier).setLocale(AppLocale.en),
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
  });

  final HudSection section;
  final bool selected;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;

    return InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: () => ref.read(selectedSectionProvider.notifier).select(section),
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
          Text(
            value,
            style: text.titleLg.copyWith(color: colors.onSurface),
          ),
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
  const _InfoCard({
    required this.title,
    this.subtitle,
    required this.body,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String body;
  final Widget? trailing;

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
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: text.titleMd.copyWith(color: colors.onSurface),
                    ),
                    if (subtitle case final subtitleText?) ...[
                      const SizedBox(height: HudTokens.gutterXs),
                      Text(
                        subtitleText,
                        style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
              ...[trailing].whereType<Widget>(),
            ],
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Text(body, style: text.bodyMd.copyWith(color: colors.onSurfaceVariant)),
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
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: onTap,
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
            Icon(Icons.arrow_forward_ios, size: 16, color: colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _CompactIconButton extends StatelessWidget {
  const _CompactIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      onTap: onPressed,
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
      onTap: () {
        final next = locale == AppLocale.pt ? AppLocale.en : AppLocale.pt;
        ref.read(localeProvider.notifier).setLocale(next);
      },
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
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

Future<void> _launchExternal(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
