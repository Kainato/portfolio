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
  'Perfil de Caio “Kainato” Calado': 'Profile of Caio “Kainato” Calado',
  'QR code do portfólio': 'Portfolio QR code',
  'Aponte a câmera do celular para abrir o perfil. Bom para imprimir ou mostrar numa conversa.':
      'Point your phone camera to open the profile. Handy to print or show in a conversation.',
  'Mudar tema': 'Change theme',
  'Análise e Desenvolvimento de Sistemas': 'Systems Analysis and Development',
  'Universidade Tiradentes': 'Tiradentes University',
  'Ciência da Computação': 'Computer Science',
  'Português': 'Portuguese',
  'Nativo': 'Native',
  'Inglês': 'English',
  'Intermediário': 'Intermediate',
  'Espanhol': 'Spanish',
  'Básico': 'Basic',
  'Clean Architecture': 'Clean Architecture',
  'APIs REST': 'REST APIs',
  '07/2025 até 05/2026': 'Jul 2025 to May 2026',
  '11/2024 até 05/2026': 'Nov 2024 to May 2026',
  '11/2021 até 11/2024': 'Nov 2021 to Nov 2024',
  '02/2020 até 11/2024': 'Feb 2020 to Nov 2024',
  '10 meses': '10 months',
  '1 ano e 6 meses': '1 year and 6 months',
  '3 anos': '3 years',
  '4 anos e 9 meses': '4 years and 9 months',
  'Sou desenvolvedor Flutter com mais de 6 anos criando aplicações para Android, iOS e Web. Contribuí para produtos clínicos usados em 9 unidades, liderei equipes de 4 a 6 pessoas e ajudei a reduzir a geração de relatórios de uma semana para menos de 5 minutos. Tenho experiência com arquitetura, APIs REST, testes, publicação mobile e gestão ágil.':
      'I am a Flutter developer with over 6 years building apps for Android, iOS, and web. I contributed to clinical products used at 9 locations, led teams of 4 to 6 people, and helped reduce report generation from one week to under 5 minutes. My experience includes architecture, REST APIs, testing, mobile releases, and agile delivery.',
  '“A arte de fazer o complexo parecer fácil no primeiro clique.”':
      '“The art of making the complex feel easy from the very first click.”',
  'Liderei o planejamento, o escopo e a entrega dos projetos de desenvolvimento Flutter Mundos Portaria e Mundos Mobile para a rede de clínicas. Desenvolvi o app Mundos Portaria, automatizando a consulta das listas diárias de pacientes e o registro de status de atendimento (chegada, recepção, falta e pendência). Implementei fluxos de autenticação e de registro de evoluções terapêuticas no Mundos Mobile, aplicativo de uso diário nas unidades.':
      'I led planning, scope, and delivery for the Mundos Portaria and Mundos Mobile Flutter projects for the clinic network. I built Mundos Portaria to automate daily patient lists and visit status tracking (arrival, reception, absence, and pending). I also implemented authentication and therapy progress workflows in Mundos Mobile, used daily across the clinics.',
  'Colaborei e desenvolvi o TeaTech, plataforma web unificada em Laravel e Filament que substituiu processos em papel por uma solução digital usada em 9 unidades, com mais de 3.000 perfis ativos. Reduzi o tempo de geração de relatórios financeiros e terapêuticos de cerca de uma semana para menos de 5 minutos com a implementação do TeaTech. Realizei manutenções evolutivas e corretivas nos apps Flutter Mundos Mobile e Mundos Portaria, criando a funcionalidade de anamneses integrada ao registro de evoluções terapêuticas.':
      'I contributed to and built TeaTech, a unified Laravel and Filament web platform that replaced paper processes with a digital solution used across 9 locations and more than 3,000 active profiles. TeaTech reduced financial and therapy report generation from about a week to under 5 minutes. I also maintained the Mundos Mobile and Mundos Portaria Flutter apps and added anamnesis workflows integrated with therapy progress records.',
  'Desenvolvi soluções em Flutter para uma plataforma clínica voltada ao atendimento de pessoas autistas, atuando no frontend e na integração com APIs REST. Implementei formulários complexos com regras avançadas de validação para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia. Estruturei as operações iniciais de cadastro e manutenção de registros com Dart, Provider e MobX, em colaboração com equipes multidisciplinares.':
      'I built Flutter solutions for a clinical platform supporting autistic people, working on the frontend and REST API integration. I implemented complex forms with advanced validation for therapy progress, anamnesis, medical records, individual development plans, and therapy plans. I also structured initial record creation and maintenance with Dart, Provider, and MobX in collaboration with multidisciplinary teams.',
  'Conduzi a reescrita da lógica, do frontend e da arquitetura do sistema completo, eliminando dívidas técnicas e estruturando fluxos de UI/UX utilizados até hoje. Desenvolvi, mantive e publiquei aplicações multiplataforma (Android, iOS e web) para cerca de 10 clínicas, com mais de 2.000 usuários ativos, reduzindo o tempo de geração de relatórios de 2 semanas para 1 dia. Estabeleci rotinas de versionamento com entregas quinzenais cadenciadas de novas funcionalidades e correções, e implementei formulários complexos para fluxos clínicos.':
      'I rewrote the system logic, frontend, and architecture, removing technical debt and establishing UI/UX workflows still in use. I developed, maintained, and released cross-platform Android, iOS, and web apps for about 10 clinics and over 2,000 active users, reducing report generation from 2 weeks to 1 day. I set up versioning routines with biweekly feature and fix releases and implemented complex forms for clinical workflows.',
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
  'SOBRE MIM': 'ABOUT ME',
  'HABILIDADES': 'SKILLS',
  'PROJETOS': 'PROJECTS',
  'Tecnologias, linguagens, frameworks e ferramentas que domino e utilizo no dia a dia.':
      'Technologies, languages, frameworks, and tools I master and use every day.',
  'Cases apresentados pelo problema, processo, decisões e resultado — não apenas pelo código.':
      'Case studies presented through the problem, process, decisions, and outcome—not just the code.',
  'Transformo processos complexos em produtos digitais simples de usar.':
      'I turn complex processes into digital products that are simple to use.',
  'DESENVOLVEDOR FLUTTER SÊNIOR · MOBILE & WEB':
      'SENIOR FLUTTER DEVELOPER · MOBILE & WEB',
  'DESENVOLVEDOR FLUTTER · MOBILE & WEB': 'FLUTTER DEVELOPER · MOBILE & WEB',
  'Desenvolvedor Flutter Sênior': 'Senior Flutter Developer',
  'Trabalho com Flutter em produtos mobile e web, da arquitetura à interface, conectando necessidades reais de negócio a experiências claras e confiáveis.':
      'I work with Flutter on mobile and web products, from architecture to interface, connecting real business needs with clear and reliable experiences.',
  'Mais de 6 anos criando aplicações Flutter para Android, iOS e Web. Já liderei equipes de 4 a 6 pessoas e entreguei produtos usados diariamente em 9 unidades clínicas, com mais de 5 mil downloads na Google Play.':
      'Over 6 years building Flutter apps for Android, iOS, and web. I have led teams of 4 to 6 people and delivered products used daily across 9 clinic locations, with more than 5,000 Google Play downloads.',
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
  'Jaboatão dos Guararapes · PE': 'Jaboatão dos Guararapes · PE',
  'Disponível para trabalho remoto e híbrido':
      'Available for remote and hybrid work',
  'Minha trajetória profissional em desenvolvimento e liderança.':
      'My professional journey in software development and leadership.',
  'FORMAÇÃO': 'EDUCATION',
  'IDIOMAS': 'LANGUAGES',
  'Análise e Desenvolvimento de Sistemas · UNIT':
      'Systems Analysis and Development · UNIT',
  '2024–2025 · curso incompleto': '2024–2025 · incomplete degree',
  'Ciência da Computação · CESAR School': 'Computer Science · CESAR School',
  '2020–2021 · curso incompleto': '2020–2021 · incomplete degree',
  'Português · Nativo': 'Portuguese · Native',
  'Inglês · Intermediário (B1)': 'English · Intermediate (B1)',
  'Espanhol · Básico': 'Spanish · Basic',
  'Sou desenvolvedor Flutter com ': 'I am a Flutter developer with ',
  'mais de 6 anos de experiência': 'over 6 years of experience',
  ' criando aplicações Flutter para Android, iOS e Web. Contribuí para produtos clínicos usados em ':
      ' building Flutter apps for Android, iOS, and web. I contributed to clinical products used across ',
  '9 unidades clínicas': '9 clinic locations',
  ', liderei equipes de 4 a 6 pessoas e ajudei a reduzir a geração de relatórios de uma semana para menos de 5 minutos. Tenho experiência com arquitetura, APIs REST, testes, publicação mobile e gestão ágil.':
      ', led teams of 4 to 6 people, and helped reduce report generation from one week to under 5 minutes. My experience includes architecture, REST APIs, testing, mobile releases, and agile project management.',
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
  'Digitalização e Unificação de Processos':
      'Process Digitization and Unification',
  'Desenvolvimento Mobile Flutter': 'Flutter Mobile Development',
  'Gestão Ágil e Liderança': 'Agile Management and Leadership',
  'Desenvolvimento Cross-Platform': 'Cross-Platform Development',
  'Arquitetura & Engenharia': 'Architecture & Engineering',
  'Publicação & DevOps Mobile': 'Mobile Release & DevOps',
  'UI/UX Design & Prototipagem': 'UI/UX Design & Prototyping',
  'Teatec — Amigo Tech & Clínica Mundos':
      'Teatec — Amigo Tech & Clínica Mundos',
  'Plataforma web para digitalizar processos e unificar sistemas da Clínica Mundos.':
      'Web platform to digitize processes and unify Clínica Mundos systems.',
  'Na atuação junto à Amigo Tech e à Clínica Mundos, colaborei no desenvolvimento da Teatec, migrando processos em papel e centralizando 3 sistemas antigos em uma única solução. A unificação acelerou a geração de relatórios e métricas da clínica.':
      'While working with Amigo Tech and Clínica Mundos, I contributed to Teatec, migrating paper processes and consolidating 3 legacy systems into one solution. This unification sped up the clinic’s reports and metrics.',
  'Processos em papel e informações distribuídas em três sistemas antigos dificultavam a operação e a geração de relatórios.':
      'Paper processes and information spread across three legacy systems made operations and reporting difficult.',
  'Colaboração no desenvolvimento de uma plataforma web que centralizou os sistemas e digitalizou os processos da clínica.':
      'Contributed to a web platform that centralized the systems and digitized clinic processes.',
  'A centralização acelerou a geração de relatórios e métricas para a Clínica Mundos.':
      'Centralization sped up reporting and metrics for Clínica Mundos.',
  'App Corporativo — Clínica Mundos': 'Corporate App — Clínica Mundos',
  'Aplicativo mobile das filiais integrado à plataforma Teatech.':
      'Mobile app for branch offices integrated with the Teatech platform.',
  'Na Amigo Tech / Clínica Mundos, construí e implementei funcionalidades mobile para o aplicativo corporativo usado pelas filiais. A integração com a Teatech é feita via APIs REST, com GetX para gerenciamento de estado e navegação.':
      'At Amigo Tech / Clínica Mundos, I built and implemented mobile features for the corporate app used by branch offices. It integrates with Teatech through REST APIs, using GetX for state management and navigation.',
  'Plataforma cross-platform para redes de clínicas de terapia.':
      'Cross-platform platform for therapy clinic networks.',
  'Construção e manutenção da plataforma principal da startup para mobile e web, usada diariamente por mais de 10 redes de clínicas e suas filiais. Arquitetura reativa com MobX e Provider, integração com APIs REST e publicação nas lojas Google Play e App Store.':
      'Built and maintained the startup’s main mobile and web platform, used daily by more than 10 clinic networks and their branches. Reactive architecture with MobX and Provider, REST API integration, and releases on Google Play and the App Store.',
  'Manter uma plataforma de atendimento usada diariamente por múltiplas redes de clínicas em dispositivos móveis e web.':
      'Maintain a care platform used daily by multiple clinic networks on mobile and web.',
  'Construção e manutenção do produto cross-platform em Flutter, com arquitetura reativa, integração REST e rotinas de publicação nas lojas.':
      'Built and maintained the cross-platform Flutter product with reactive architecture, REST integration, and app store release workflows.',
  'A plataforma atendia mais de 10 redes de clínicas e suas filiais.':
      'The platform served more than 10 clinic networks and their branches.',
  'Laboratório de programação dedicado a algoritmos, estruturas de dados e performance em Dart.':
      'Programming lab focused on algorithms, data structures, and Dart performance.',
  'Ambiente de pesquisa e prática em engenharia de software no ecossistema Dart, com implementações de algoritmos avançados e estruturas de dados otimizadas.':
      'A software engineering research and practice environment in the Dart ecosystem, with advanced algorithm implementations and optimized data structures.',
  'Plataforma de documentação técnica que organiza cursos, aprendizados e boas práticas.':
      'Technical documentation platform organizing courses, learnings, and best practices.',
  'Documentação escalável publicada em produção para catalogar cursos, aprendizados, notas de desenvolvimento e boas práticas. O versionamento segue conceitos de GitOps.':
      'Scalable production documentation for cataloging courses, learnings, development notes, and best practices. Versioning follows GitOps concepts.',
  'Este portfólio': 'This portfolio',
  'Portfólio profissional responsivo que reúne trajetória, projetos e métricas de impacto.':
      'Responsive professional portfolio bringing together career history, projects, and impact metrics.',
  'Aplicação web responsiva desenvolvida para centralizar o histórico profissional, os projetos e seus resultados, com publicação contínua via GitHub Pages.':
      'Responsive web app built to bring together professional history, projects, and outcomes, with continuous publishing through GitHub Pages.',
  'Não foi possível abrir o link': 'Unable to open link',
  'Confira sua conexão com a internet e tente novamente.':
      'Check your internet connection and try again.',
  '"A arte de fazer o complexo parecer fácil no primeiro clique"':
      '“The art of making the complex feel easy from the very first click.”',
  'Abrir referência sobre ': 'Open reference for ',
  'Claro': 'Light',
  'Escuro': 'Dark',
  'Sistema': 'System',
  'Tema': 'Theme',
  'Selecionar tema': 'Select theme',
  'Abrir opções de tema': 'Open theme options',
  'Tema atual: ': 'Current theme: ',
  'Ok': 'OK',
  'Digitalização de processos': 'Process digitization',
  'Algoritmos': 'Algorithms',
  'Estruturas de dados': 'Data structures',
  'Nov/2024 – Mai/2026': 'Nov 2024 – May 2026',
  'Jun/2026 – atual': 'Jun 2026 – present',
  'Jul/2025 – Mai/2026': 'Jul 2025 – May 2026',
  'Nov/2024 – Jul/2025': 'Nov 2024 – Jul 2025',
  'Nov/2021 – Nov/2024': 'Nov 2021 – Nov 2024',
  'Fev/2020 – Nov/2021': 'Feb 2020 – Nov 2021',
  'Desenvolvedor de software': 'Software Developer',
  'Meus projetos': 'My Projects',
  'Jogo Flutter com 12 fases publicado para Web.':
      'Flutter game with 12 levels, published for the web.',
  'Jogo independente estruturado por feature em camadas de domínio, dados e apresentação, com build publicado na Web.':
      'Independent game structured by feature, with domain, data, and presentation layers, published on the web.',
  'Criar um jogo completo com escopo organizado e estrutura preparada para evoluir por fases.':
      'Create a complete game with a well-organized scope and an architecture ready to grow across levels.',
  'Implementei 12 fases em Flutter, organizando cada feature com separação entre domínio, dados e apresentação.':
      'Built 12 levels in Flutter, organizing each feature with clear separation between domain, data, and presentation.',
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
  'Desenvolvedor Flutter com mais de 6 anos entregando apps Android, iOS e Web em produção para redes de clínicas de saúde, com mais de 5 mil downloads na Google Play e uso diário em 9 unidades clínicas. Propus e conduzi a reestruturação da arquitetura de um app clínico antes do lançamento, liderei um time de 4 a 6 pessoas como Gerente de Projetos de TI e mentorei desenvolvedores júnior e estagiários. Stack: Flutter/Dart, Riverpod, Provider, MobX, GetX, Clean Architecture, Dio e APIs REST, Firebase, testes unitários e de widget e CI/CD com GitHub Actions, além de backend com Laravel. Uso desenvolvimento assistido por IA (Claude Code e Codex) com revisão crítica e validação do código gerado.':
      'Flutter developer with 6+ years delivering production Android, iOS, and web apps for healthcare clinic networks, with 5,000+ Google Play downloads and daily use across 9 clinics. Proposed and led a clinical app architecture overhaul before launch, led a team of 4–6 as IT Project Manager, and mentored junior developers and interns. Stack: Flutter/Dart, Riverpod, Provider, MobX, GetX, Clean Architecture, Dio and REST APIs, Firebase, unit and widget testing, and CI/CD with GitHub Actions, plus Laravel backend development. I use AI-assisted development (Claude Code and Codex) with critical review and validation of generated code.',
  'Mobile': 'Mobile', 'Web': 'Web', 'Gerência de estado': 'State Management',
  'Arquitetura': 'Architecture', 'Integração': 'Integration',
  'Firebase e BaaS': 'Firebase & BaaS', 'Armazenamento local': 'Local Storage',
  'Testes': 'Testing', 'Versionamento e CI/CD': 'Version Control & CI/CD',
  'Backend': 'Backend', 'IA no desenvolvimento': 'AI-Assisted Development',
  'Ferramentas': 'Tools', 'Metodologias e gestão': 'Methodologies & Management',
  'Android e iOS': 'Android and iOS', 'build e publicação nas lojas': 'builds and app store releases',
  'Testes unitários': 'Unit tests', 'Testes de widget': 'Widget tests',
  'pull requests': 'pull requests', 'code review': 'code review',
  'revisão e validação de código gerado': 'review and validation of generated code',
  'Docker (básico)': 'Docker (basic)',
  'Desenvolvimento e QA': 'Development & QA',
  'Inteligência artificial': 'Artificial Intelligence',
  'Produto e design': 'Product & Design',
  'Desenvolvimento Android e iOS com Flutter (Udemy, 2025)': 'Android and iOS Development with Flutter (Udemy, 2025)',
  'O Futuro do QA na Era da IA: Como Testar Software na Prática (EBAC, 2024)': 'The Future of QA in the AI Era: How to Test Software in Practice (EBAC, 2024)',
  'Workshop Claude Code (PM3, 2026)': 'Claude Code Workshop (PM3, 2026)',
  'Imersão Inteligência Artificial na Prática (Daxus, 2026)': 'AI in Practice Immersion (Daxus, 2026)',
  'Dados na Prática: Analise um Negócio com IA (EBAC, 2026)': 'Data in Practice: Analyze a Business with AI (EBAC, 2026)',
  'IA Escreve. Mas Ela Sabe Contar uma Boa História? (EBAC, 2026)': 'AI Can Write. But Can It Tell a Good Story? (EBAC, 2026)',
  'Imersão Dev: Agentes de IA (Alura, 2025)': 'Dev Immersion: AI Agents (Alura, 2025)',
  'Product Manager na Prática: da Ideia à Decisão de Produto (EBAC, 2026)': 'Product Manager in Practice: From Idea to Product Decision (EBAC, 2026)',
  'Figma na Prática: Crie seu Primeiro Protótipo do Zero com IA (EBAC, 2026)': 'Figma in Practice: Create Your First Prototype from Scratch with AI (EBAC, 2026)',
  'Sprint Design: Identidade Visual (EBAC, 2026)': 'Design Sprint: Visual Identity (EBAC, 2026)',
  'Design Gráfico: Como Transformar seu Portfólio em Renda (EBAC, 2026)': 'Graphic Design: How to Turn Your Portfolio into Income (EBAC, 2026)',
  'Missão Portfólio Design no Behance (EBAC, 2026)': 'Behance Design Portfolio Mission (EBAC, 2026)',
};
