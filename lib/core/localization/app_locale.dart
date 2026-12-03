import 'package:flutter/widgets.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

/// Supported UI languages matching the HTML prototype's PT / EN switcher.
enum AppLocale {
  pt('PT'),
  en('EN');

  const AppLocale(this.code);
  final String code;
}

/// Provides bilingual HUD chrome labels and English counterparts for
/// Portuguese strings parsed from `assets/cv.md`.
class HudStrings {
  HudStrings(this.locale) : _l10n = lookupAppLocalizations(Locale(locale.name));

  final AppLocale locale;
  final AppLocalizations _l10n;

  bool get isPt => locale == AppLocale.pt;

  // Header & Navigation
  String get contactCta => _l10n.contactCta;
  String get contactCaioCta => _l10n.contactCaioCta;
  String get backToHub => _l10n.backToHub;

  String get tabProfile => _l10n.tabProfile;
  String get tabQuests => _l10n.tabQuests;
  String get tabProjects => _l10n.tabProjects;
  String get tabSkills => _l10n.tabSkills;

  // Mobile V3 Portals
  String get portalProfile => _l10n.portalProfile;
  String get portalQuests => _l10n.portalQuests;
  String get portalProjects => _l10n.portalProjects;
  String get portalSkills => _l10n.portalSkills;

  // Profile panel
  String get availabilityBadge => _l10n.availabilityBadge;
  String get heroSubtitle => _l10n.heroSubtitle;
  String get playerStatsTitle => _l10n.playerStatsTitle;
  String get statYearsLabel => _l10n.statYearsLabel;
  String get statDownloadsLabel => _l10n.statDownloadsLabel;
  String get statClinicsLabel => _l10n.statClinicsLabel;
  String get statProfilesLabel => _l10n.statProfilesLabel;
  String get clinicsShortLabel => _l10n.clinicsShortLabel;
  String get softSkillsHeading => _l10n.softSkillsHeading;

  // Quests panel
  String get questLogTitle => _l10n.questLogTitle;
  String missionsCleared(int count) => _l10n.missionsCleared(count);

  // Projects panel
  String get inventoryTitle => _l10n.inventoryTitle;
  String equippedItems(int count) => _l10n.equippedItems(count);

  String projectActionLabel(String url, String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('anti-ux')) return _l10n.actionPlay;
    if (url.contains('github.com')) return 'GitHub';
    if (url.contains('vercel.app')) return _l10n.actionVisit;
    return _l10n.actionOpen;
  }

  // Skill Tree panel
  String get skillTreeTitle => _l10n.skillTreeTitle;
  String get techStackCardTitle => _l10n.techStackCardTitle;
  String get educationCardTitle => _l10n.educationCardTitle;
  String get languagesCardTitle => _l10n.languagesCardTitle;
  String get managementLabel => _l10n.managementLabel;
  String get toggleThemeTooltip => _l10n.toggleThemeTooltip;
  String get playerDossierTitle => _l10n.playerDossierTitle;
  String get quickLinksTitle => _l10n.quickLinksTitle;
  String get portfolioLinkLabel => _l10n.portfolioLinkLabel;
  String get phoneLinkLabel => _l10n.phoneLinkLabel;
  String get activeQuestLabel => _l10n.activeQuestLabel;
  String get questClearedLabel => _l10n.questClearedLabel;

  /// Returns [ptText] verbatim when [AppLocale.pt] is active (guaranteeing
  /// `assets/cv.md` fidelity), or a matching English rendering when [AppLocale.en]
  /// is selected.
  String translateCvText(String ptText) {
    if (isPt) return ptText;
    return _enCvMap[ptText] ?? ptText;
  }

  static const Map<String, String> _enCvMap = {
    'Desenvolvedor Flutter': 'Flutter Developer',
    'Disponível para trabalho remoto e híbrido':
        'Available for remote and hybrid work',
    'Desenvolvedor Flutter com mais de 6 anos entregando apps Android, iOS e Web em produção para redes de clínicas de saúde, com mais de 5 mil downloads na Google Play e uso diário em 9 unidades clínicas. Liderei um time de 4 a 6 pessoas como Gerente de Projetos de TI e, antes disso, sem cargo de liderança, propus e conduzi a reestruturação da arquitetura de um app clínico antes do lançamento. Comunico decisões técnicas para públicos do júnior à diretoria e atuo na mentoria de desenvolvedores. Stack: Flutter/Dart, Riverpod, MobX, Clean Architecture, APIs REST, Firebase, testes unitários e de widget e CI/CD com GitHub Actions.':
        'Flutter Developer with 6+ years shipping production Android, iOS, and Web apps for healthcare clinic networks, achieving 5,000+ Google Play downloads and daily usage across 9 clinics. Led a 4–6 person team as IT Project Manager and previously proposed and led a pre-launch clinical app architecture overhaul. Communicates technical decisions from junior engineers to executive leadership and mentors developers. Stack: Flutter/Dart, Riverpod, MobX, Clean Architecture, REST APIs, Firebase, unit & widget tests, and GitHub Actions CI/CD.',
    'Projetos independentes': 'Independent Projects',
    '06/2026 – atual': '06/2026 – present',
    'Gerente de Projetos de TI': 'IT Project Manager',
    'Programador de Sistemas da Informação': 'Information Systems Programmer',
    'Desenvolvedor de Software': 'Software Developer',
    'Portfólio interativo': 'Interactive Portfolio',
    'Português': 'Portuguese',
    'Nativo': 'Native',
    'Inglês': 'English',
    'Intermediário (B1)': 'Intermediate (B1)',
    'Espanhol': 'Spanish',
    'Básico': 'Basic',
    'Comunicação estratégica e adaptável':
        'Strategic & Adaptable Communication',
    'Influência sem autoridade hierárquica':
        'Influence Without Formal Authority',
    'Autonomia na execução': 'Execution Ownership',
    'Clareza e documentação técnica': 'Clarity & Technical Documentation',
    'Mentoria e desenvolvimento de pessoas': 'Mentorship & People Development',
    'Desenvolvimento e QA': 'Development & QA',
    'Inteligência artificial': 'Artificial Intelligence',
    'Produto e design': 'Product & Design',
    'Armazenamento local': 'Local Storage',
    'Gerência de estado': 'State Management',
    'Arquitetura': 'Architecture',
    'Integração': 'Integrations',
    'Testes': 'Testing',
    'Versionamento': 'Version Control',
    'CI/CD e publicação': 'CI/CD & Publishing',
    'IA no desenvolvimento': 'AI in Development',
    'Ferramentas': 'Tools',
    'Metodologias e gestão': 'Methodologies & Management',
  };
}
