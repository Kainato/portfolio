import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/portfolio/data/cv_markdown_parser.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('CvMarkdownParser with assets/cv.md', () {
    late String rawMarkdown;

    setUpAll(() {
      rawMarkdown = File('assets/cv.md').readAsStringSync();
    });

    test('parses identity, contact info, summary, and highlights', () {
      final profile = CvMarkdownParser.parse(rawMarkdown);

      expect(profile.fullName, 'CAIO CALADO DE ARAÚJO');
      expect(profile.shortName, 'CAIO CALADO');
      expect(profile.headline, 'Desenvolvedor Flutter');

      expect(profile.contact.location, 'Jaboatão dos Guararapes - PE');
      expect(profile.contact.phone, '+55 (81) 99211-3718');
      expect(profile.contact.email, 'caiocaladaraujo@gmail.com');
      expect(
        profile.contact.linkedInUrl,
        'https://www.linkedin.com/in/kainato',
      );
      expect(
        profile.contact.linkedInEnUrl,
        'https://www.linkedin.com/in/kainato/?locale=en-US',
      );
      expect(profile.contact.githubUrl, 'https://github.com/Kainato');
      expect(profile.contact.githubHandle, '@Kainato');
      expect(
        profile.contact.portfolioUrl,
        'https://kainato.github.io/portfolio',
      );
      expect(
        profile.contact.availability,
        'Disponível para trabalho remoto e híbrido',
      );

      expect(profile.summary, contains('mais de 6 anos'));
      expect(profile.summary, isNot(contains('**')));
      expect(profile.metrics.yearsExperience, '6+');
      expect(profile.metrics.levelBadge, 'LV. 06+');
      expect(profile.metrics.playStoreDownloads, '5K+');
      expect(profile.metrics.activeClinics, '9');
      expect(profile.metrics.activeProfiles, '3K+');
    });

    test('parses all 5 professional experiences and marks active quest', () {
      final profile = CvMarkdownParser.parse(rawMarkdown);

      expect(profile.experiences, hasLength(5));
      expect(profile.experiences.first.role, 'Desenvolvedor Flutter');
      expect(profile.experiences.first.company, 'Projetos independentes');
      expect(profile.experiences.first.isActive, isTrue);
      expect(profile.experiences.first.bullets, hasLength(4));

      expect(profile.experiences[1].company, 'Amigo Tech / Clínica Mundos');
      expect(profile.experiences[1].isActive, isFalse);
      expect(profile.experiences[1].bullets, hasLength(5));

      expect(profile.experiences.last.company, 'TiTa Therapy');
      expect(profile.experiences.last.period, '02/2020 – 11/2021');
    });

    test('parses all 5 projects and normalizes URLs without scheme', () {
      final profile = CvMarkdownParser.parse(rawMarkdown);

      expect(profile.projects, hasLength(5));
      expect(profile.projects[0].title, 'Anti-UX Quest');
      expect(
        profile.projects[0].url,
        'https://kainato.github.io/anti_ux_quest/',
      );
      expect(profile.projects[0].bullets, hasLength(2));

      expect(profile.projects[2].title, 'PokédexOS');
      expect(profile.projects[2].url, 'https://kainato.github.io/pokedex-os');

      expect(profile.projects[3].title, 'Bibliotech');
      expect(profile.projects[3].url, 'https://bibliotech-three.vercel.app');

      expect(profile.projects[4].title, 'Dart Lab');
      expect(profile.projects[4].url, 'https://github.com/Kainato/dart_lab');
    });

    test(
      'parses skills (keeping commas inside parentheses), soft skills, education, certifications, and languages',
      () {
        final profile = CvMarkdownParser.parse(rawMarkdown);

        expect(profile.technicalSkills, hasLength(14));
        final mobileSkill = profile.technicalSkills.first;
        expect(mobileSkill.category, 'Mobile');
        expect(
          mobileSkill.items,
          contains(
            'apps Android e iOS (build, configuração nativa e publicação nas lojas)',
          ),
        );

        final firebaseSkill = profile.technicalSkills.firstWhere(
          (s) => s.category == 'Firebase e BaaS',
        );
        expect(firebaseSkill.items, [
          'Firebase (Firestore, Realtime Database)',
          'Supabase',
        ]);

        expect(profile.softSkills, hasLength(5));
        expect(profile.education, hasLength(2));

        expect(profile.certificationGroups, hasLength(3));
        final aiGroup = profile.certificationGroups[1];
        expect(aiGroup.title, 'Inteligência artificial');
        expect(
          aiGroup.items,
          contains('Dados na Prática: Analise um Negócio com IA (EBAC, 2026)'),
        );

        expect(profile.languages, hasLength(3));
        expect(profile.languages.first.name, 'Português');
        expect(profile.languages.first.level, 'Nativo');
      },
    );
  });

  group('Portfolio Riverpod state providers', () {
    test('toggles theme mode, locale, and selected section', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      expect(container.read(themeModeProvider), ThemeMode.light);
      container.read(themeModeProvider.notifier).toggle();
      expect(container.read(themeModeProvider), ThemeMode.dark);
      expect(prefs.getString('theme_mode'), 'dark');

      expect(container.read(localeProvider), anyOf(AppLocale.pt, AppLocale.en));
      container.read(localeProvider.notifier).setLocale(AppLocale.en);
      expect(container.read(localeProvider), AppLocale.en);
      expect(prefs.getString('locale'), 'en');

      expect(container.read(selectedSectionProvider), HudSection.profile);
      container
          .read(selectedSectionProvider.notifier)
          .select(HudSection.quests);
      expect(container.read(selectedSectionProvider), HudSection.quests);
    });
  });
}
