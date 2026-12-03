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
  const HudStrings(this.locale);

  final AppLocale locale;

  bool get isPt => locale == AppLocale.pt;

  String pick(String pt, String en) => isPt ? pt : en;

  // Header & Navigation
  String get contactCta => pick('Contatar', 'Contact');
  String get contactCaioCta => pick('Contatar Caio', 'Contact Caio');
  String get backToHub => pick('Voltar ao Hub', 'Back to Hub');

  String get tabProfile => pick('Perfil', 'Profile');
  String get tabQuests => pick('Quests (Exp)', 'Quests (Exp)');
  String get tabProjects => pick('Projetos', 'Projects');
  String get tabSkills => pick('Skill Tree', 'Skill Tree');

  // Mobile V3 Portals
  String get portalProfile => pick('1. Perfil & Contato', '1. Profile & Contact');
  String get portalQuests =>
      pick('2. Quest Log (Experiência)', '2. Quest Log (Experience)');
  String get portalProjects =>
      pick('3. Inventory (Projetos)', '3. Inventory (Projects)');
  String get portalSkills =>
      pick('4. Skill Tree & Certs', '4. Skill Tree & Certs');

  // Profile panel
  String get availabilityBadge =>
      pick('DISPONÍVEL • REMOTO / HÍBRIDO', 'AVAILABLE • REMOTE / HYBRID');
  String get heroSubtitle => pick(
        'Desenvolvedor Flutter Sênior • Arquitetura & Liderança Técnica',
        'Senior Flutter Developer • Architecture & Tech Leadership',
      );
  String get playerStatsTitle => pick('STATUS DO JOGADOR', 'PLAYER STATS');
  String get statYearsLabel => pick('Anos em Flutter', 'Years in Flutter');
  String get statDownloadsLabel =>
      pick('Downloads Play Store', 'Play Store Downloads');
  String get statClinicsLabel => pick('Unidades Clínicas', 'Active Clinics');
  String get statProfilesLabel =>
      pick('Perfis no TeaTech', 'TeaTech Profiles');
  String get clinicsShortLabel => pick('Clínicas', 'Clinics');
  String get softSkillsHeading =>
      pick('TRAÇOS DE GUILDA — SOFT SKILLS', 'GUILD TRAITS — SOFT SKILLS');

  // Quests panel
  String get questLogTitle => pick(
        'QUEST LOG — EXPERIÊNCIA PROFISSIONAL',
        'QUEST LOG — WORK EXPERIENCE',
      );
  String missionsCleared(int count) => '$count MISSIONS CLEARED';

  // Projects panel
  String get inventoryTitle =>
      pick('INVENTORY — PROJETOS EM DESTAQUE', 'INVENTORY — FEATURED PROJECTS');
  String equippedItems(int count) => '$count EQUIPPED ITEMS';

  String projectActionLabel(String url, String title) {
    final lowerTitle = title.toLowerCase();
    if (lowerTitle.contains('anti-ux')) return pick('Jogar', 'Play');
    if (url.contains('github.com')) return 'GitHub';
    if (url.contains('vercel.app')) return pick('Visitar', 'Visit');
    return pick('Abrir', 'Open');
  }

  // Skill Tree panel
  String get skillTreeTitle => pick(
        'SKILL TREE — STACK, FORMAÇÃO & IDIOMAS',
        'SKILL TREE — TECH STACK, EDUCATION & LANGUAGES',
      );
  String get techStackCardTitle =>
      pick('Stack Técnica', 'Technical Stack');
  String get educationCardTitle =>
      pick('Formação & Certificações', 'Education & Certifications');
  String get languagesCardTitle =>
      pick('Idiomas & Gestão', 'Languages & Management');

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
    'Comunicação estratégica e adaptável': 'Strategic & Adaptable Communication',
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
