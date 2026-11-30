import 'package:flutter/material.dart';
import 'package:kainato_portfolio/app/home/sections/experience_timeline.dart';
import 'package:kainato_portfolio/app/home/sections/education_section.dart';
import 'package:kainato_portfolio/app/home/sections/languages_section.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/core/extension/context_extension.dart';
import 'package:kainato_portfolio/core/models/portfolio_project.dart';
import 'package:kainato_portfolio/core/models/skill_category.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/core/utils/tab_transition_sound.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';

import '../../../core/localization/app_language.dart';

class ProfileTabsSection extends StatefulWidget {
  const ProfileTabsSection({super.key});

  @override
  State<ProfileTabsSection> createState() => _ProfileTabsSectionState();
}

class _ProfileTabsSectionState extends State<ProfileTabsSection>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this)
      ..addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (!_tabController.indexIsChanging &&
        _selectedTab != _tabController.index) {
      setState(() => _selectedTab = _tabController.index);
      playTabTransitionSound();
    }
  }

  @override
  void dispose() {
    _tabController
      ..removeListener(_onTabChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProfileCard(
    padding: const EdgeInsets.fromLTRB(30, 20, 30, 30),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          onTap: (index) => setState(() => _selectedTab = index),
          tabs: [
            Tab(text: tr('Experiências')),
          Tab(text: tr('Meus projetos')),
            Tab(text: tr('Stack')),
          Tab(text: tr('Licenças e certificações')),
          ],
        ),
        const SizedBox(height: 20),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: KeyedSubtree(
            key: ValueKey(_selectedTab),
            child: _buildTab(context, _selectedTab),
          ),
        ),
      ],
    ),
  );

  Widget _buildTab(BuildContext context, int index) => switch (index) {
    0 => const _ExperienceTab(),
    1 => const _ProjectsTab(),
    2 => const _StackTab(),
    _ => const _CertificationsTab(),
  };
}

class _ProjectsTab extends StatelessWidget {
  const _ProjectsTab();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (final project in PortfolioData.projects)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _ProjectCard(project: project),
        ),
    ],
  );
}

class _ExperienceTab extends StatelessWidget {
  const _ExperienceTab();
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
    final summary = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(tr(PortfolioData.profile.quote), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.primary)),
      const SizedBox(height: 12),
      Text(tr(PortfolioData.profile.summary), style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.55)),
    ]);
    final educationAndLanguages = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const EducationSection(), const SizedBox(height: 16), const LanguagesSection(),
    ]);
    return box.maxWidth < 760
        ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            summary,
            const SizedBox(height: 24),
            const ExperienceTimeline(),
            const SizedBox(height: 24),
            educationAndLanguages,
          ])
        : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Expanded(flex: 3, child: ExperienceTimeline()),
            const SizedBox(width: 28),
            Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [summary, const SizedBox(height: 24), educationAndLanguages])),
          ]);
  });
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});
  final PortfolioProject project;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project.order,
                  style: TextStyle(color: colors.onPrimaryContainer),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(project.title),
                      style: context.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      tr(project.subtitle),
                      style: context.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (project.period != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        tr(project.period!),
                        style: context.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tag
                  in project.tags.isEmpty
                      ? project.stack.split(' • ')
                      : project.tags)
                _Tag(label: tr(tag)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            tr(project.description),
            style: context.bodyMedium?.copyWith(height: 1.45),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => _showProjectDetails(context, project),
                icon: const Icon(Icons.article_outlined, size: 17),
                label: Text(tr('Ver detalhes')),
              ),
              if (project.repositoryUrl != null)
                TextButton.icon(
                  onPressed: () =>
                      openExternalUrl(context, project.repositoryUrl!),
                  icon: const Icon(Icons.code, size: 17),
                  label: Text(tr('Repositório')),
                ),
              if (project.demoUrl != null)
                TextButton.icon(
                  onPressed: () => openExternalUrl(context, project.demoUrl!),
                  icon: const Icon(Icons.open_in_new, size: 17),
                  label: Text(tr('Demo')),
                ),
              if (project.url != null)
                TextButton.icon(
                  onPressed: () => openExternalUrl(context, project.url!),
                  icon: const Icon(Icons.launch, size: 17),
                  label: Text(tr('Ver case')),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        tr(PortfolioData.profile.quote),
        style: context.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 14),
      Text(
        tr(PortfolioData.profile.summary),
        style: context.bodyMedium?.copyWith(height: 1.55),
      ),
      const SizedBox(height: 24),
      const EducationSection(),
      const SizedBox(height: 16),
      const LanguagesSection(),
    ],
  );
}

class _StackTab extends StatelessWidget {
  const _StackTab();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final entry in const <String, List<String>>{
        'Mobile': ['Flutter', 'Dart', 'Android e iOS', 'build e publicação nas lojas'],
        'Web': ['Flutter Web', 'HTML', 'CSS'],
        'Gerência de estado': ['Riverpod', 'Provider', 'MobX', 'GetX'],
        'Arquitetura': ['Clean Architecture', 'MVVM', 'MVC', 'SOLID', 'Clean Code'],
        'Integração': ['APIs REST', 'Dio', 'WebSockets', 'deep links'],
        'Firebase e BaaS': ['Firebase (Firestore, Realtime Database)', 'Supabase'],
        'Armazenamento local': ['Hive', 'SharedPreferences'],
        'Testes': ['Testes unitários', 'Testes de widget'],
        'Versionamento e CI/CD': ['Git', 'GitHub', 'pull requests', 'code review', 'GitHub Actions', 'Google Play Console', 'App Store Connect'],
        'Backend': ['PHP', 'Laravel', 'Filament', 'MySQL', 'Docker (básico)'],
        'IA no desenvolvimento': ['Claude Code', 'Codex', 'revisão e validação de código gerado'],
        'Ferramentas': ['Android Studio', 'Xcode', 'VS Code', 'Figma', 'Postman', 'Insomnia', 'FlutterFlow'],
        'Metodologias e gestão': ['Scrum', 'Kanban', 'Jira', 'Trello', 'ClickUp'],
      }.entries)
        _TextSkillGroup(title: entry.key, items: entry.value),
    ],
  );
}

class _TextSkillGroup extends StatelessWidget {
  const _TextSkillGroup({required this.title, required this.items});
  final String title;
  final List<String> items;
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, child: Card(margin: const EdgeInsets.only(bottom: 10), child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(tr(title), style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)), const SizedBox(height: 10), Wrap(alignment: WrapAlignment.start, spacing: 8, runSpacing: 8, children: [for (final item in items) Chip(label: Text(tr(item)))])]))));
}

class _CertificationsTab extends StatelessWidget {
  const _CertificationsTab();
  static const courses = <String, List<String>>{
    'Desenvolvimento e QA': ['Desenvolvimento Android e iOS com Flutter (Udemy, 2025)', 'O Futuro do QA na Era da IA: Como Testar Software na Prática (EBAC, 2024)'],
    'Inteligência artificial': ['Workshop Claude Code (PM3, 2026)', 'Imersão Inteligência Artificial na Prática (Daxus, 2026)', 'Dados na Prática: Analise um Negócio com IA (EBAC, 2026)', 'IA Escreve. Mas Ela Sabe Contar uma Boa História? (EBAC, 2026)', 'Imersão Dev: Agentes de IA (Alura, 2025)'],
    'Produto e design': ['Product Manager na Prática: da Ideia à Decisão de Produto (EBAC, 2026)', 'Figma na Prática: Crie seu Primeiro Protótipo do Zero com IA (EBAC, 2026)', 'Sprint Design: Identidade Visual (EBAC, 2026)', 'Design Gráfico: Como Transformar seu Portfólio em Renda (EBAC, 2026)', 'Missão Portfólio Design no Behance (EBAC, 2026)'],
  };
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [for (final group in courses.entries) _TextSkillGroup(title: group.key, items: group.value)]);
}

class _SkillGroup extends StatelessWidget {
  const _SkillGroup({required this.category});
  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr(category.name),
            style: context.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            tr(category.description),
            style: context.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              for (final skill in category.skills) _Tag(label: tr(skill.name)),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant.withValues(alpha: .45)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(label, style: context.labelSmall),
    );
  }
}

Future<void> _showProjectDetails(
  BuildContext context,
  PortfolioProject project,
) => showDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(tr(project.title)),
    content: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (project.period != null) ...[
            Text(tr(project.period!)),
            const SizedBox(height: 14),
          ],
          _Detail(
            title: tr('Contexto e desafio'),
            body: project.challenge ?? project.subtitle,
          ),
          _Detail(
            title: tr('Solução'),
            body: project.solution ?? project.description,
          ),
          if (project.impact != null)
            _Detail(title: tr('Impacto'), body: project.impact!),
          _Detail(
            title: tr('Tecnologias'),
            body:
                (project.tags.isEmpty
                        ? project.stack.split(' • ')
                        : project.tags)
                    .map(tr)
                    .join(' · '),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(tr('Fechar')),
      ),
    ],
  ),
);

class _Detail extends StatelessWidget {
  const _Detail({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(tr(body), style: context.bodyMedium?.copyWith(height: 1.45)),
      ],
    ),
  );
}
