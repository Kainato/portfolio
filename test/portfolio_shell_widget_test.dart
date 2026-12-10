import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/app/app.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/mobile/mobile_section_page.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestPtLocaleNotifier extends LocaleNotifier {
  @override
  AppLocale build() => AppLocale.pt;
}

// Goldens are generated on Windows; CI (Linux) differs by sub-2% anti-aliasing.
class _TolerantGoldenComparator extends LocalFileComparator {
  _TolerantGoldenComparator(super.testFile);

  static const double _tolerance = 0.02;

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final ComparisonResult result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );
    final bool withinTolerance =
        result.passed || result.diffPercent <= _tolerance;
    result.dispose();
    if (withinTolerance) return true;
    return super.compare(imageBytes, golden);
  }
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
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        cvProfileProvider.overrideWith((ref) async => _sampleProfile()),
        localeProvider.overrideWith(_TestPtLocaleNotifier.new),
      ],
      child: const KainatoPortfolioApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _loadBrandFonts() async {
  const families = {
    'Rajdhani': [
      'assets/fonts/Rajdhani-SemiBold.ttf',
      'assets/fonts/Rajdhani-Bold.ttf',
    ],
    'Inter': [
      'assets/fonts/Inter-Regular.ttf',
      'assets/fonts/Inter-SemiBold.ttf',
    ],
    'JetBrainsMono': ['assets/fonts/JetBrainsMono-Medium.ttf'],
  };
  for (final family in families.entries) {
    final loader = FontLoader(family.key);
    for (final path in family.value) {
      loader.addFont(rootBundle.load(path));
    }
    await loader.load();
  }
}

void main() {
  setUpAll(() {
    final current = goldenFileComparator as LocalFileComparator;
    goldenFileComparator = _TolerantGoldenComparator(
      current.basedir.resolve('portfolio_shell_widget_test.dart'),
    );
  });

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

  testWidgets('navegacao por destinos no desktop', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(1280, 900));

    expect(find.byKey(const ValueKey('shell-nav-inicio')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('shell-nav-projetos')));
    await tester.pumpAndSettle();

    expect(find.textContaining('INVENTORY'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('shell-nav-servicos')));
    await tester.pumpAndSettle();

    expect(find.textContaining('SKILL TREE'), findsOneWidget);
  });

  testWidgets('navegacao por portais no mobile', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(390, 844));

    expect(find.byKey(const ValueKey('shell-nav-inicio')), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('mobile-portal-2. Quest Log (Experiência)')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Quests (Exp)'), findsOneWidget);

    await tester.tap(find.byTooltip('Voltar ao Hub'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('shell-nav-inicio')), findsOneWidget);
  });

  testWidgets('abre cada portal mobile na secao correspondente', (
    tester,
  ) async {
    await _pumpPortfolioApp(tester, size: const Size(390, 844));

    const portals = {
      '1. Perfil & Contato': HudSection.profile,
      '2. Quest Log (Experiência)': HudSection.quests,
      '3. Inventory (Projetos)': HudSection.projects,
      '4. Skill Tree & Certs': HudSection.skills,
    };
    for (final entry in portals.entries) {
      await tester.tap(find.byKey(ValueKey('mobile-portal-${entry.key}')));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<MobileSectionPage>(find.byType(MobileSectionPage))
            .section,
        entry.value,
      );

      await tester.tap(find.byTooltip('Voltar ao Hub'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('troca tema e idioma no hub mobile', (tester) async {
    await _pumpPortfolioApp(tester, size: const Size(390, 844));

    await tester.tap(find.byKey(const ValueKey('mobile-theme-toggle')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    expect(find.text('Contatar Caio'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('mobile-locale-toggle')));
    await tester.pumpAndSettle();
    expect(find.text('Contact Caio'), findsOneWidget);
  });

  testWidgets('sem overflow de layout em todas as larguras', (tester) async {
    const sizes = [
      Size(390, 844),
      Size(700, 900),
      Size(800, 900),
      Size(900, 900),
      Size(1100, 900),
      Size(1280, 900),
    ];
    const portals = [
      '1. Perfil & Contato',
      '2. Quest Log (Experiência)',
      '3. Inventory (Projetos)',
      '4. Skill Tree & Certs',
    ];

    for (final size in sizes) {
      await _pumpPortfolioApp(tester, size: size);
      expect(tester.takeException(), isNull, reason: 'hub $size');

      if (find
          .byKey(const ValueKey('mobile-portal-1. Perfil & Contato'))
          .evaluate()
          .isNotEmpty) {
        for (final portal in portals) {
          await tester.tap(find.byKey(ValueKey('mobile-portal-$portal')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$portal $size');
          await tester.tap(find.byTooltip('Voltar ao Hub'));
          await tester.pumpAndSettle();
        }
      } else {
        for (final destination in const ['inicio', 'projetos', 'servicos']) {
          await tester.tap(find.byKey(ValueKey('shell-nav-$destination')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$destination $size');
        }
      }
    }
  });

  testWidgets('golden: desktop 1280x900', (tester) async {
    await tester.runAsync(_loadBrandFonts);
    await _pumpPortfolioApp(tester, size: const Size(1280, 900));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desktop_1280x900.png'),
    );
  });

  testWidgets('golden: mobile hub 390x844', (tester) async {
    await tester.runAsync(_loadBrandFonts);
    await _pumpPortfolioApp(tester, size: const Size(390, 844));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/mobile_390x844.png'),
    );
  });
}
