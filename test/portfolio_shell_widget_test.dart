import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/main.dart';

class _TestPtLocaleNotifier extends LocaleNotifier {
  @override
  AppLocale build() => AppLocale.pt;
}

CvProfile _sampleProfile() {
  return const CvProfile(
    fullName: 'Caio Calado de Araujo',
    shortName: 'Caio Calado',
    headline: 'Desenvolvedor Flutter',
    contact: CvContactInfo(
      location: 'Recife - PE',
      phone: '+55 (81) 99211-3718',
      email: 'caiocaladaraujo@gmail.com',
      linkedInUrl: 'https://linkedin.com/in/kainato',
      linkedInEnUrl: 'https://linkedin.com/in/kainato/?locale=en-US',
      githubUrl: 'https://github.com/Kainato',
      portfolioUrl: 'https://kainato.github.io/portfolio',
      availability: 'Disponivel para trabalho remoto e hibrido',
    ),
    summary:
        'Desenvolvedor Flutter com mais de 6 anos e mais de 5 mil downloads em 9 unidades clinicas.',
    metrics: CvHighlights(
      yearsExperience: '6+',
      playStoreDownloads: '5K+',
      activeClinics: '9',
      activeProfiles: '3K+',
    ),
    experiences: [
      CvExperience(
        role: 'Desenvolvedor Flutter',
        company: 'Projetos independentes',
        period: '06/2026 – atual',
        bullets: ['Flutter Web com Riverpod', 'CI/CD no GitHub Actions'],
        isActive: true,
      ),
      CvExperience(
        role: 'Desenvolvedor de Software',
        company: 'Amigo Tech / Clinica Mundos',
        period: '07/2025 – 05/2026',
        bullets: ['GetX e Dio', 'Laravel Filament'],
        isActive: false,
      ),
      CvExperience(
        role: 'Gerente de Projetos de TI',
        company: 'Clinica Mundos',
        period: '11/2024 – 07/2025',
        bullets: ['Scrum e Kanban', 'Mentoria'],
        isActive: false,
      ),
      CvExperience(
        role: 'Programador de Sistemas da Informacao',
        company: 'TiTa Therapy',
        period: '11/2021 – 11/2024',
        bullets: ['MVVM com MobX e Provider', 'Design System'],
        isActive: false,
      ),
      CvExperience(
        role: 'Desenvolvedor de Software',
        company: 'TiTa Therapy',
        period: '02/2020 – 11/2021',
        bullets: ['APIs REST com Dio'],
        isActive: false,
      ),
    ],
    projects: [
      CvProject(
        title: 'Anti-UX Quest',
        stack: 'Flutter, Dart',
        url: 'https://kainato.github.io/anti_ux_quest/',
        summary: 'Jogo em Flutter',
        bullets: ['12 fases'],
      ),
      CvProject(
        title: 'Portfólio interativo',
        stack: 'Flutter Web',
        url: 'https://kainato.github.io/portfolio',
        summary: 'Portfolio pessoal',
        bullets: ['Tema claro/escuro'],
      ),
      CvProject(
        title: 'PokédexOS',
        stack: 'React 19, TypeScript, Vite',
        url: 'https://kainato.github.io/pokedex-os',
        summary: 'Pokedex responsiva',
        bullets: ['Cache local'],
      ),
      CvProject(
        title: 'Bibliotech',
        stack: 'Docusaurus, TypeScript, React',
        url: 'https://bibliotech-three.vercel.app',
        summary: 'Base de conhecimento',
        bullets: ['Deploy continuo'],
      ),
      CvProject(
        title: 'Dart Lab',
        stack: 'Dart',
        url: 'https://github.com/Kainato/dart_lab',
        summary: 'Algoritmos com testes',
        bullets: ['Testes unitarios'],
      ),
    ],
    technicalSkills: [
      CvSkillCategory(
        category: 'Arquitetura',
        items: ['Clean Architecture', 'MVVM', 'SOLID'],
      ),
      CvSkillCategory(category: 'Mobile', items: ['Flutter', 'Dart']),
      CvSkillCategory(category: 'Web', items: ['Flutter Web', 'HTML', 'CSS']),
      CvSkillCategory(
        category: 'Metodologias e gestao',
        items: ['Scrum', 'Kanban', 'Jira'],
      ),
    ],
    softSkills: [
      CvSoftSkill(
        title: 'Comunicacao',
        description: 'Comunicacao estrategica.',
      ),
      CvSoftSkill(title: 'Autonomia', description: 'Execucao ponta a ponta.'),
    ],
    education: [CvEducation(rawText: 'ADS, UNIT, 2024-2025')],
    certificationGroups: [
      CvCertificationGroup(
        title: 'Desenvolvimento e QA',
        items: ['Flutter', 'QA na Era da IA'],
      ),
    ],
    languages: [
      CvLanguage(name: 'Portugues', level: 'Nativo'),
      CvLanguage(name: 'Ingles', level: 'Intermediario (B1)'),
    ],
  );
}

Future<void> _pumpPortfolioApp(
  WidgetTester tester, {
  required Size size,
}) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        cvProfileProvider.overrideWith((ref) async => _sampleProfile()),
        localeProvider.overrideWith(_TestPtLocaleNotifier.new),
      ],
      child: const KainatoPortfolioApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('troca de tema Light/Dark no desktop', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(1280, 900));

    MaterialApp app = tester.widget(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);

    await tester.tap(find.byKey(const ValueKey('theme-dark')));
    await tester.pumpAndSettle();

    app = tester.widget(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('troca de idioma PT/EN no desktop', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(1280, 900));

    expect(find.text('Projetos'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('lang-en')));
    await tester.pumpAndSettle();

    expect(find.text('Projects'), findsOneWidget);
  });

  testWidgets('navegacao por abas no desktop', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(1280, 900));

    expect(find.text('PLAYER DOSSIER'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('desktop-tab-quests')));
    await tester.pumpAndSettle();

    expect(find.textContaining('QUEST LOG'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('desktop-tab-projects')));
    await tester.pumpAndSettle();

    expect(find.textContaining('INVENTORY'), findsOneWidget);
  });

  testWidgets('navegacao por portais no mobile', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(390, 844));

    expect(find.text('LINK START'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('mobile-portal-2. Quest Log (Experiência)')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quests (Exp)'), findsOneWidget);

    await tester.tap(find.byTooltip('Voltar ao Hub'));
    await tester.pumpAndSettle();

    expect(find.text('LINK START'), findsOneWidget);
  });
}
