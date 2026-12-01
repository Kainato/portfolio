import 'package:flutter/foundation.dart';

enum AppLanguage { ptBr, enUs }

class AppLanguageController extends ChangeNotifier {
  AppLanguageController._() : _language = _resolveInitialLanguage();
  static final instance = AppLanguageController._();
  AppLanguage _language;
  AppLanguage get language => _language;
  bool get isEnglish => _language == AppLanguage.enUs;

  static AppLanguage _resolveInitialLanguage() {
    for (final locale in PlatformDispatcher.instance.locales) {
      final languageCode = locale.languageCode.toLowerCase();

      if (languageCode == 'en') return AppLanguage.enUs;
      if (languageCode == 'pt') return AppLanguage.ptBr;
    }

    return AppLanguage.ptBr;
  }

  void setLanguage(AppLanguage language) {
    if (_language == language) return;
    _language = language;
    notifyListeners();
  }
}

/// English translations for the portfolio's Portuguese source copy.
String tr(String source) => AppLanguageController.instance.isEnglish
    ? (_english[source] ?? source)
    : source;

const Map<String, String> _english = {
  'Gerente de Projetos de TI': 'IT Project Manager',
  'Jaboatão dos Guararapes, PE': 'Jaboatão dos Guararapes, Pernambuco',
  'Disponível': 'Available',
  'Aceita remoto': 'Open to remote work',
  'Falar comigo': 'Contact me',
  'Currículo': 'Resume',
  'Currículo em PDF': 'Resume PDF',
  'Escrever para Caio': 'Write to Caio',
  'Sua mensagem chega no e-mail de Caio, e a resposta vem direto para o seu.':
      'Your message goes to Caio’s email, and the reply comes straight to yours.',
  'Seu nome': 'Your name',
  'Seu e-mail': 'Your email',
  'Telefone ou WhatsApp (opcional)': 'Phone or WhatsApp (optional)',
  'Empresa (opcional)': 'Company (optional)',
  'Mensagem': 'Message',
  'Enviar mensagem': 'Send message',
  'País': 'Country',
  'Campo obrigatório': 'This field is required',
  'Informe um e-mail válido': 'Enter a valid email address',
  'Nome': 'Name',
  'Telefone': 'Phone',
  'Empresa': 'Company',
  'Mensagem enviada pelo portfólio': 'Message from your portfolio',
  'Experiências': 'Experience',
  'Projetos': 'Projects',
  'Sobre mim': 'About me',
  'Stack': 'Stack',
  'Formação': 'Education',
  'Início em': 'Started',
  'Habilidades': 'Skills',
  'Idiomas': 'Languages',
  'Compartilhar': 'Share',
  'Compartilhar perfil': 'Share profile',
  'Copiar link': 'Copy link',
  'Link copiado': 'Link copied',
  'Compartilhar por': 'Share via',
  'QR code do portfólio': 'Portfolio QR code',
  'Aponte a câmera do celular para abrir o perfil. Bom para imprimir ou mostrar numa conversa.':
      'Point your phone camera to open the profile. Handy to print or show in a conversation.',
  'Mudar tema': 'Change theme',
  'Análise e Desenvolvimento de Sistemas': 'Systems Analysis and Development',
  'Ciência da Computação': 'Computer Science',
  'Português': 'Portuguese',
  'Nativo': 'Native',
  'Inglês': 'English',
  'Espanhol': 'Spanish',
  'Básico': 'Basic',
  'Clean Architecture': 'Clean Architecture',
  'APIs REST': 'REST APIs',
  'Sobre': 'About',
  'Contato': 'Contact',
  'Certificados': 'Certificates',
  'Ir para a seção Sobre': 'Go to the About section',
  'Ir para a seção Habilidades': 'Go to the Skills section',
  'Ir para a seção Projetos': 'Go to the Projects section',
  'Ir para a seção Contato': 'Go to the Contact section',
  'Abrir certificações no LinkedIn': 'Open certifications on LinkedIn',
  'Conecte-se Comigo': 'Connect with me',
  'Abrir menu de navegação': 'Open navigation menu',
  'Selecionar idioma': 'Select language',
  'Português (Brasil)': 'Portuguese (Brazil)',
  'Inglês (EUA)': 'English (US)',
  'Ver mais e ir para a seção de projetos':
      'See more and go to the Projects section',
  'Ver projetos': 'View projects',
  'Abrir perfil no GitHub em uma nova aba': 'Open GitHub profile in a new tab',
  'Abrir perfil no LinkedIn em uma nova aba':
      'Open LinkedIn profile in a new tab',
  'Foto de Caio Calado de Araújo': 'Photo of Caio Calado de Araújo',
  'anos com Flutter': 'years with Flutter',
  'Desenvolvedor Flutter': 'Flutter Developer',
  'Desenvolvedor de Software': 'Software Developer',
  'Programador de Sistemas da Informação': 'Information Systems Programmer',
  'Projetos independentes': 'Independent Projects',
  'unidades clínicas': 'clinic locations',
  'downloads na Google Play': 'Google Play downloads',
  'EXPERIÊNCIA': 'EXPERIENCE',
  'FORMAÇÃO': 'EDUCATION',
  'IDIOMAS': 'LANGUAGES',
  'VAMOS CONVERSAR?': "LET'S TALK",
  'Tem um projeto interessante?': 'Have an interesting project?',
  'Abrir ': 'Open ',
  'Ver detalhes': 'View details',
  'Repositório': 'Repository',
  'Ver case': 'View case',
  'Contexto e desafio': 'Context and challenge',
  'Solução': 'Solution',
  'Impacto': 'Impact',
  'Tecnologias': 'Technologies',
  'Fechar': 'Close',
  'Mobile & Frontend': 'Mobile & Frontend',
  'Desenvolvimento multiplataforma e interfaces modernas':
      'Cross-platform development and modern interfaces',
  'Backend & Dashboards': 'Backend & Dashboards',
  'Servidores, APIs e painéis administrativos':
      'Servers, APIs, and admin dashboards',
  'Dados & Cloud': 'Data & Cloud',
  'Armazenamento, autenticação e infraestrutura em nuvem':
      'Storage, authentication, and cloud infrastructure',
  'Publicação & Ferramentas': 'Delivery & Tools',
  'Versionamento, CI/CD e ferramentas de desenvolvimento':
      'Version control, CI/CD, and development tools',
  'Não foi possível abrir o link': 'Unable to open link',
  'Confira sua conexão com a internet e tente novamente.':
      'Check your internet connection and try again.',
  'Abrir referência sobre ': 'Open reference for ',
  'Claro': 'Light',
  'Escuro': 'Dark',
  'Sistema': 'System',
  'Tema': 'Theme',
  'Selecionar tema': 'Select theme',
  'Abrir opções de tema': 'Open theme options',
  'Tema atual: ': 'Current theme: ',
  'Ok': 'OK',
  'Meus projetos': 'My Projects',
  'Jogo publicado na Web com 12 fases.':
      'Game published on the web with 12 levels.',
  'Licenças e certificações': 'Licenses & Certifications',
  'remoto e híbrido': 'remote and hybrid',
  'E-mail': 'Email',
  'WhatsApp': 'WhatsApp',
  'WhatsApp: ': 'WhatsApp: ',
  'LinkedIn': 'LinkedIn',
  'GitHub': 'GitHub',
  'Portfólio': 'Portfolio',
  'Mobile': 'Mobile',
  'Web': 'Web',
  'Gerência de estado': 'State Management',
  'Arquitetura': 'Architecture',
  'Integração': 'Integration',
  'Firebase e BaaS': 'Firebase & BaaS',
  'Armazenamento local': 'Local Storage',
  'Testes': 'Testing',
  'Backend': 'Backend',
  'IA no desenvolvimento': 'AI-Assisted Development',
  'Ferramentas': 'Tools',
  'Metodologias e gestão': 'Methodologies & Management',
  'Android e iOS': 'Android and iOS',
  'pull requests': 'pull requests',
  'code review': 'code review',
  'Docker (básico)': 'Docker (basic)',
  'Desenvolvimento e QA': 'Development & QA',
  'Inteligência artificial': 'Artificial Intelligence',
  'Produto e design': 'Product & Design',
  'Desenvolvimento Android e iOS com Flutter (Udemy, 2025)':
      'Android and iOS Development with Flutter (Udemy, 2025)',
  'O Futuro do QA na Era da IA: Como Testar Software na Prática (EBAC, 2024)':
      'The Future of QA in the AI Era: How to Test Software in Practice (EBAC, 2024)',
  'Workshop Claude Code (PM3, 2026)': 'Claude Code Workshop (PM3, 2026)',
  'Imersão Inteligência Artificial na Prática (Daxus, 2026)':
      'AI in Practice Immersion (Daxus, 2026)',
  'Dados na Prática: Analise um Negócio com IA (EBAC, 2026)':
      'Data in Practice: Analyze a Business with AI (EBAC, 2026)',
  'IA Escreve. Mas Ela Sabe Contar uma Boa História? (EBAC, 2026)':
      'AI Can Write. But Can It Tell a Good Story? (EBAC, 2026)',
  'Imersão Dev: Agentes de IA (Alura, 2025)':
      'Dev Immersion: AI Agents (Alura, 2025)',
  'Product Manager na Prática: da Ideia à Decisão de Produto (EBAC, 2026)':
      'Product Manager in Practice: From Idea to Product Decision (EBAC, 2026)',
  'Figma na Prática: Crie seu Primeiro Protótipo do Zero com IA (EBAC, 2026)':
      'Figma in Practice: Create Your First Prototype from Scratch with AI (EBAC, 2026)',
  'Sprint Design: Identidade Visual (EBAC, 2026)':
      'Design Sprint: Visual Identity (EBAC, 2026)',
  'Design Gráfico: Como Transformar seu Portfólio em Renda (EBAC, 2026)':
      'Graphic Design: How to Turn Your Portfolio into Income (EBAC, 2026)',
  'Missão Portfólio Design no Behance (EBAC, 2026)':
      'Behance Design Portfolio Mission (EBAC, 2026)',
  'Jaboatão dos Guararapes - PE': 'Jaboatão dos Guararapes, Pernambuco',
  'Remoto e híbrido': 'Remote and hybrid',
  'Perfil de Caio Calado de Araújo': 'Profile of Caio Calado de Araújo',
  'Inglês · Intermediário (B1)': 'English · Intermediate (B1)',
  'Intermediário (B1)': 'Intermediate (B1)',
  'incompleto': 'incomplete',
  '06/2026 – atual': 'Jun 2026 – present',
  '07/2025 – 05/2026': 'Jul 2025 – May 2026',
  '11/2024 – 07/2025': 'Nov 2024 – Jul 2025',
  '11/2021 – 11/2024': 'Nov 2021 – Nov 2024',
  '02/2020 – 11/2021': 'Feb 2020 – Nov 2021',
  '1 semana → < 5 min': '1 week → < 5 min',
  '5 mil+': '5,000+',
  'pessoas lideradas': 'people led',
  'para gerar relatórios': 'to generate reports',
  'Ecossistema Mundos / TeaTech': 'Mundos / TeaTech Ecosystem',
  'Apps Mundos Mobile e Mundos Portaria conectados à plataforma TeaTech.':
      'Mundos Mobile and Mundos Portaria apps connected to the TeaTech platform.',
  'Jogo Flutter com 12 fases, publicado na Web.':
      'Flutter game with 12 levels, published on the web.',
  'Jogo em Flutter com 12 fases, organizado em Clean Architecture por feature e publicado na Web.':
      'A 12-level Flutter game, organized with Clean Architecture by feature and published on the web.',
  'Estruturei o jogo em Clean Architecture por feature, com 12 fases em Flutter.':
      'Structured the game with Clean Architecture by feature and built 12 levels in Flutter.',
  'Apps Android, iOS e Web para plataforma clínica usada em cerca de 10 clínicas.':
      'Android, iOS, and web apps for a clinical platform used by about 10 clinics.',
  'Desenvolvi, mantive e publiquei aplicações Android, iOS e Web para cerca de 10 clínicas, com mais de 2.000 usuários ativos.':
      'Developed, maintained, and released Android, iOS, and web apps for about 10 clinics, with more than 2,000 active users.',
  'Unificar 3 sistemas legados, substituir processos em papel e conectar os apps mobile à plataforma web.':
      'Unify 3 legacy systems, replace paper processes, and connect the mobile apps to the web platform.',
  'Evoluí Mundos Mobile e Mundos Portaria, integrei anamneses ao registro de evoluções terapêuticas e colaborei na implantação do TeaTech com Laravel e Filament.':
      'Evolved Mundos Mobile and Mundos Portaria, integrated anamnesis with therapy progress records, and contributed to the TeaTech rollout with Laravel and Filament.',
  'TeaTech unificou 3 sistemas e substituiu processos em papel em 9 unidades, com mais de 3.000 perfis ativos. Relatórios passaram de cerca de 1 semana para menos de 5 minutos.':
      'TeaTech unified 3 systems and replaced paper processes across 9 locations, with more than 3,000 active profiles. Reports went from about 1 week to under 5 minutes.',
  'Desenvolver fluxos e formulários para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia.':
      'Develop workflows and forms for therapy progress, anamnesis, medical records, individual development plans, and therapy plans.',
  'Propus e conduzi a reestruturação da arquitetura Flutter com MVVM, MobX e Provider antes do lançamento, criei um design system no Figma e implementei persistência local e notificações push.':
      'Proposed and led a Flutter architecture overhaul with MVVM, MobX, and Provider before launch, created a design system in Figma, and implemented local persistence and push notifications.',
  'Apps publicados para cerca de 10 clínicas e mais de 2.000 usuários ativos; relatórios de 2 semanas para 1 dia; mais de 5 mil downloads na Google Play.':
      'Apps released for about 10 clinics and more than 2,000 active users; reports reduced from 2 weeks to 1 day; more than 5,000 Google Play downloads.',
  'Flutter • Dart • Clean Architecture • Web':
      'Flutter • Dart • Clean Architecture • Web',
  'Flutter • GetX • Dio • Laravel • Filament • MySQL • Docker':
      'Flutter • GetX • Dio • Laravel • Filament • MySQL • Docker',
  'Flutter • MVVM • MobX • Provider • Firebase • Hive':
      'Flutter • MVVM • MobX • Provider • Firebase • Hive',
  'anos de experiência com Flutter': 'years of Flutter experience',
  'configuração nativa': 'native setup',
  'publicação nas lojas': 'app store releases',
  'deep links': 'deep links',
  'testes unitários': 'unit tests',
  'testes de widget': 'widget tests',
  'Versionamento': 'Version control',
  'CI/CD e publicação': 'CI/CD and releases',
  'build': 'builds',
  'Desenvolvedor Flutter com mais de 6 anos entregando apps Android, iOS e Web em produção para redes de clínicas de saúde, com mais de 5 mil downloads na Google Play e uso diário em 9 unidades clínicas. Liderei um time de 4 a 6 pessoas como Gerente de Projetos de TI e, antes disso, sem cargo de liderança, propus e conduzi a reestruturação da arquitetura de um app clínico antes do lançamento. Comunico decisões técnicas para públicos do júnior à diretoria e atuo na mentoria de desenvolvedores. Stack: Flutter/Dart, Riverpod, MobX, Clean Architecture, APIs REST, Firebase, testes unitários e de widget e CI/CD com GitHub Actions.':
      'Flutter developer with over 6 years delivering production Android, iOS, and web apps for healthcare clinic networks, with more than 5,000 Google Play downloads and daily use across 9 clinic locations. I led a team of 4 to 6 as IT Project Manager and, before taking on a leadership role, proposed and led a clinical app architecture overhaul before launch. I communicate technical decisions to audiences from junior developers to executives and mentor developers. Stack: Flutter/Dart, Riverpod, MobX, Clean Architecture, REST APIs, Firebase, unit and widget tests, and CI/CD with GitHub Actions.',
  'Desenvolvi o Anti-UX Quest, jogo em Flutter com 12 fases, Clean Architecture por feature e publicado na Web. Desenvolvi meu portfólio em Flutter Web com Riverpod e tema claro/escuro. Automatizei builds e publicações com pipelines de CI/CD no GitHub Actions, aplicando testes unitários e expandindo a cobertura com testes de widget. Uso Claude Code e Codex com revisão crítica e validação do código gerado.':
      'Developed Anti-UX Quest, a 12-level Flutter game using Clean Architecture by feature and published on the web. Built my portfolio in Flutter Web with Riverpod and light/dark themes. Automated project builds and releases with GitHub Actions CI/CD pipelines, applying unit tests and expanding coverage with widget tests. I use Claude Code and Codex with critical review and validation of generated code.',
  'Evoluí os apps Flutter Mundos Mobile e Mundos Portaria (GetX e Dio), entregando anamneses integradas ao registro de evoluções terapêuticas, usadas em 9 unidades. Implementei deep links (App Links no Android e Universal Links no iOS) para conectar os apps mobile ao ecossistema TeaTech. Colaborei na implantação do TeaTech, que unificou 3 sistemas legados e substituiu processos em papel em 9 unidades, com mais de 3.000 perfis ativos e relatórios reduzidos de cerca de 1 semana para menos de 5 minutos. Desenvolvi views Blade e consultas SQL em MySQL, trabalhando com Docker, e introduzi testes unitários e code review via pull requests.':
      'Evolved the Flutter apps Mundos Mobile and Mundos Portaria (GetX and Dio), delivering anamnesis integrated with therapy progress records used across 9 locations. Implemented deep links (Android App Links and iOS Universal Links) to connect the mobile apps to the TeaTech ecosystem. Contributed to the TeaTech rollout, which unified 3 legacy systems and replaced paper processes across 9 locations, with more than 3,000 active profiles and reports reduced from about 1 week to under 5 minutes. Developed Blade views and MySQL queries in a Docker environment, and introduced unit tests and pull request code reviews.',
  'Desenvolvi o app Flutter Mundos Portaria para automatizar a consulta das listas diárias de pacientes e o registro de status de atendimento. Entreguei fluxos de autenticação com sessão persistida via SharedPreferences e de registro de evoluções terapêuticas no Mundos Mobile. Liderei planejamento, escopo e entrega dos projetos Flutter de um time de 4 a 6 pessoas, com Scrum e Kanban no Jira. Apliquei práticas Lean que aceleraram as entregas e trouxeram mais previsibilidade aos prazos, e mentorei um desenvolvedor júnior em Flutter, arquitetura e boas práticas.':
      'Developed the Flutter app Mundos Portaria to automate daily patient lists and appointment status tracking. Delivered authentication flows with sessions persisted through SharedPreferences and therapy progress records in Mundos Mobile. Led planning, scope, and delivery for a 4–6-person Flutter team using Scrum and Kanban in Jira. Applied Lean practices that accelerated delivery and improved schedule predictability, and mentored a junior developer in Flutter, architecture, and coding practices.',
  'Sem cargo de liderança, propus à diretoria e conduzi a reestruturação da lógica, do frontend e da arquitetura do app Flutter com MVVM, MobX e Provider antes do lançamento. Criei um design system no Figma que segue em uso e prototipei telas no FlutterFlow para validação com a gestão. Desenvolvi e publiquei apps Android, iOS e Web para cerca de 10 clínicas e mais de 2.000 usuários ativos, reduzindo relatórios de 2 semanas para 1 dia; o app segue na Google Play com mais de 5 mil downloads. Implantei releases quinzenais, mentorei estagiário e novos desenvolvedores, fiz code review e implementei notificações com Firebase Cloud Messaging e persistência local com Hive e SharedPreferences.':
      'Without a leadership title, proposed to management and led a Flutter app overhaul across logic, frontend, and architecture with MVVM, MobX, and Provider before launch. Created a Figma design system that remains in use and prototyped screens in FlutterFlow for management review. Developed and released Android, iOS, and web apps for about 10 clinics and more than 2,000 active users, reducing reports from 2 weeks to 1 day; the app remains on Google Play with more than 5,000 downloads. Set up biweekly releases, mentored an intern and new developers, reviewed code, and implemented Firebase Cloud Messaging plus local persistence with Hive and SharedPreferences.',
  'Desenvolvi telas e fluxos Flutter para uma plataforma clínica voltada ao atendimento de pessoas autistas, integrando APIs REST via Dio com tratamento de erros e estados de falha. Estruturei operações de cadastro e manutenção de registros com Dart, Provider e MobX, e implementei formulários para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia.':
      'Developed Flutter screens and workflows for a clinical platform serving autistic people, integrating REST APIs through Dio with error handling and failure states. Structured record creation and maintenance with Dart, Provider, and MobX, and implemented forms for therapy progress, anamnesis, medical records, individual development plans, and therapy plans.',
};
