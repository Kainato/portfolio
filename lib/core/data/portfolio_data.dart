import '../models/education.dart';
import '../models/experience.dart';
import '../models/language.dart';
import '../models/portfolio_metric.dart';
import '../models/portfolio_project.dart';
import '../models/profile.dart';

/// CV-backed content used by the portfolio sections.
abstract final class PortfolioData {
  static const Profile profile = Profile(
    name: 'Caio Calado de Araújo',
    role: 'Desenvolvedor Flutter',
    location: 'Jaboatão dos Guararapes - PE',
    availability: 'Disponível',
    workPreference: 'Remoto e híbrido',
    email: 'caiocaladaraujo@gmail.com',
    phone: '+55 (81) 99211-3718',
    website: 'https://kainato.github.io/portfolio',
    summary:
        'Desenvolvedor Flutter com mais de 6 anos entregando apps Android, iOS e Web em produção para redes de clínicas de saúde, com mais de 5 mil downloads na Google Play e uso diário em 9 unidades clínicas. Liderei um time de 4 a 6 pessoas como Gerente de Projetos de TI e, antes disso, sem cargo de liderança, propus e conduzi a reestruturação da arquitetura de um app clínico antes do lançamento. Comunico decisões técnicas para públicos do júnior à diretoria e atuo na mentoria de desenvolvedores. Stack: Flutter/Dart, Riverpod, MobX, Clean Architecture, APIs REST, Firebase, testes unitários e de widget e CI/CD com GitHub Actions.',
    resumeAsset: 'assets/home/curriculo_caio_calado.pdf',
    shareTitle: 'Perfil de Caio Calado de Araújo',
  );

  static const List<PortfolioMetric> topMetrics = [
    PortfolioMetric(value: '6+', label: 'anos com Flutter'),
    PortfolioMetric(value: '5 mil+', label: 'downloads na Google Play'),
    PortfolioMetric(value: '9', label: 'unidades clínicas'),
    PortfolioMetric(value: '4 a 6', label: 'pessoas lideradas'),
    PortfolioMetric(
      value: '1 semana → < 5 min',
      label: 'para gerar relatórios',
    ),
  ];

  static const List<Education> education = [
    Education(
      course: 'Análise e Desenvolvimento de Sistemas',
      institution: 'UNIT',
      startYear: 2024,
      endYear: 2025,
      status: 'incompleto',
    ),
    Education(
      course: 'Ciência da Computação',
      institution: 'Cesar School',
      startYear: 2020,
      endYear: 2021,
      status: 'incompleto',
    ),
  ];

  static const List<Language> languages = [
    Language(name: 'Português', level: 'Nativo'),
    Language(name: 'Inglês', level: 'Intermediário (B1)'),
    Language(name: 'Espanhol', level: 'Básico'),
  ];

  static const Map<String, List<String>> stackCategories = {
    'Mobile': [
      'Flutter',
      'Dart',
      'Android e iOS',
      'build',
      'configuração nativa',
      'publicação nas lojas',
    ],
    'Web': ['Flutter Web', 'HTML', 'CSS'],
    'Gerência de estado': ['Riverpod', 'Provider', 'MobX', 'GetX'],
    'Arquitetura': ['Clean Architecture', 'MVVM', 'MVC', 'SOLID', 'Clean Code'],
    'Integração': ['APIs REST', 'Dio', 'WebSockets', 'deep links'],
    'Firebase e BaaS': ['Firebase (Firestore, Realtime Database)', 'Supabase'],
    'Armazenamento local': ['Hive', 'SharedPreferences'],
    'Testes': ['testes unitários', 'testes de widget'],
    'Versionamento': ['Git', 'GitHub', 'pull requests', 'code review'],
    'CI/CD e publicação': [
      'GitHub Actions',
      'Google Play Console',
      'App Store Connect',
    ],
    'Backend': ['PHP', 'Laravel', 'Filament', 'MySQL', 'Docker (básico)'],
    'IA no desenvolvimento': [
      'Claude Code',
      'Codex',
      'revisão e validação do código gerado',
    ],
    'Ferramentas': [
      'Android Studio',
      'Xcode',
      'VS Code',
      'Figma',
      'Postman',
      'Insomnia',
      'FlutterFlow',
    ],
    'Metodologias e gestão': ['Scrum', 'Kanban', 'Jira', 'Trello', 'ClickUp'],
  };

  static const List<String> profileSkills = [
    'Flutter',
    'Dart',
    'Android e iOS',
    'Flutter Web',
    'HTML',
    'CSS',
    'Riverpod',
    'Provider',
    'MobX',
    'GetX',
    'Clean Architecture',
    'MVVM',
    'MVC',
    'SOLID',
    'Clean Code',
    'APIs REST',
    'Dio',
    'WebSockets',
    'deep links',
    'Firebase (Firestore, Realtime Database)',
    'Supabase',
    'Hive',
    'SharedPreferences',
    'Git',
    'GitHub',
    'pull requests',
    'code review',
    'GitHub Actions',
    'Google Play Console',
    'App Store Connect',
    'PHP',
    'Laravel',
    'Filament',
    'MySQL',
    'Docker (básico)',
    'Claude Code',
    'Codex',
    'Android Studio',
    'Xcode',
    'VS Code',
    'Figma',
    'Postman',
    'Insomnia',
    'FlutterFlow',
    'Scrum',
    'Kanban',
    'Jira',
    'Trello',
    'ClickUp',
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Desenvolvedor Flutter',
      company: 'Projetos independentes',
      period: '06/2026 – atual',
      description:
          'Desenvolvi o Anti-UX Quest, jogo em Flutter com 12 fases, Clean Architecture por feature e publicado na Web. Desenvolvi meu portfólio em Flutter Web com Riverpod e tema claro/escuro. Automatizei builds e publicações com pipelines de CI/CD no GitHub Actions, aplicando testes unitários e expandindo a cobertura com testes de widget. Uso Claude Code e Codex com revisão crítica e validação do código gerado.',
    ),
    Experience(
      role: 'Desenvolvedor de Software',
      company: 'Amigo Tech / Clínica Mundos',
      period: '07/2025 – 05/2026',
      description:
          'Evoluí os apps Flutter Mundos Mobile e Mundos Portaria (GetX e Dio), entregando anamneses integradas ao registro de evoluções terapêuticas, usadas em 9 unidades. Implementei deep links (App Links no Android e Universal Links no iOS) para conectar os apps mobile ao ecossistema TeaTech. Colaborei na implantação do TeaTech, que unificou 3 sistemas legados e substituiu processos em papel em 9 unidades, com mais de 3.000 perfis ativos e relatórios reduzidos de cerca de 1 semana para menos de 5 minutos. Desenvolvi views Blade e consultas SQL em MySQL, trabalhando com Docker, e introduzi testes unitários e code review via pull requests.',
    ),
    Experience(
      role: 'Gerente de Projetos de TI',
      company: 'Amigo Tech / Clínica Mundos',
      period: '11/2024 – 07/2025',
      description:
          'Desenvolvi o app Flutter Mundos Portaria para automatizar a consulta das listas diárias de pacientes e o registro de status de atendimento. Entreguei fluxos de autenticação com sessão persistida via SharedPreferences e de registro de evoluções terapêuticas no Mundos Mobile. Liderei planejamento, escopo e entrega dos projetos Flutter de um time de 4 a 6 pessoas, com Scrum e Kanban no Jira. Apliquei práticas Lean que aceleraram as entregas e trouxeram mais previsibilidade aos prazos, e mentorei um desenvolvedor júnior em Flutter, arquitetura e boas práticas.',
    ),
    Experience(
      role: 'Programador de Sistemas da Informação',
      company: 'TiTa Therapy',
      period: '11/2021 – 11/2024',
      description:
          'Sem cargo de liderança, propus à diretoria e conduzi a reestruturação da lógica, do frontend e da arquitetura do app Flutter com MVVM, MobX e Provider antes do lançamento. Criei um design system no Figma que segue em uso e prototipei telas no FlutterFlow para validação com a gestão. Desenvolvi e publiquei apps Android, iOS e Web para cerca de 10 clínicas e mais de 2.000 usuários ativos, reduzindo relatórios de 2 semanas para 1 dia; o app segue na Google Play com mais de 5 mil downloads. Implantei releases quinzenais, mentorei estagiário e novos desenvolvedores, fiz code review e implementei notificações com Firebase Cloud Messaging e persistência local com Hive e SharedPreferences.',
    ),
    Experience(
      role: 'Desenvolvedor de Software',
      company: 'TiTa Therapy',
      period: '02/2020 – 11/2021',
      description:
          'Desenvolvi telas e fluxos Flutter para uma plataforma clínica voltada ao atendimento de pessoas autistas, integrando APIs REST via Dio com tratamento de erros e estados de falha. Estruturei operações de cadastro e manutenção de registros com Dart, Provider e MobX, e implementei formulários para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia.',
    ),
  ];

  static const List<PortfolioProject> projects = [
    PortfolioProject(
      order: '1',
      title: 'Anti-UX Quest',
      subtitle: 'Jogo Flutter com 12 fases, publicado na Web.',
      stack: 'Flutter • Dart • Clean Architecture • Web',
      description:
          'Jogo em Flutter com 12 fases, organizado em Clean Architecture por feature e publicado na Web.',
      tags: ['Flutter', 'Dart', 'Clean Architecture', 'Web'],
      solution:
          'Estruturei o jogo em Clean Architecture por feature, com 12 fases em Flutter.',
      impact: 'Jogo publicado na Web com 12 fases.',
    ),
    PortfolioProject(
      order: '2',
      title: 'Ecossistema Mundos / TeaTech',
      subtitle:
          'Apps Mundos Mobile e Mundos Portaria conectados à plataforma TeaTech.',
      stack: 'Flutter • GetX • Dio • Laravel • Filament • MySQL • Docker',
      description:
          'Evoluí os apps Mundos Mobile e Mundos Portaria e colaborei na plataforma web TeaTech, conectando fluxos mobile ao registro de evoluções terapêuticas e aos processos das unidades.',
      tags: [
        'Flutter',
        'GetX',
        'Dio',
        'Laravel',
        'Filament',
        'MySQL',
        'Docker',
        'deep links',
      ],
      challenge:
          'Unificar 3 sistemas legados, substituir processos em papel e conectar os apps mobile à plataforma web.',
      solution:
          'Evoluí Mundos Mobile e Mundos Portaria, integrei anamneses ao registro de evoluções terapêuticas e colaborei na implantação do TeaTech com Laravel e Filament.',
      impact:
          'TeaTech unificou 3 sistemas e substituiu processos em papel em 9 unidades, com mais de 3.000 perfis ativos. Relatórios passaram de cerca de 1 semana para menos de 5 minutos.',
    ),
    PortfolioProject(
      order: '3',
      title: 'TiTa Therapy',
      subtitle:
          'Apps Android, iOS e Web para plataforma clínica usada em cerca de 10 clínicas.',
      stack: 'Flutter • MVVM • MobX • Provider • Firebase • Hive',
      description:
          'Desenvolvi, mantive e publiquei aplicações Android, iOS e Web para cerca de 10 clínicas, com mais de 2.000 usuários ativos.',
      tags: [
        'Flutter',
        'Dart',
        'MVVM',
        'MobX',
        'Provider',
        'Dio',
        'Firebase Cloud Messaging',
        'Hive',
        'SharedPreferences',
      ],
      challenge:
          'Desenvolver fluxos e formulários para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia.',
      solution:
          'Propus e conduzi a reestruturação da arquitetura Flutter com MVVM, MobX e Provider antes do lançamento, criei um design system no Figma e implementei persistência local e notificações push.',
      impact:
          'Apps publicados para cerca de 10 clínicas e mais de 2.000 usuários ativos; relatórios de 2 semanas para 1 dia; mais de 5 mil downloads na Google Play.',
    ),
  ];
}
