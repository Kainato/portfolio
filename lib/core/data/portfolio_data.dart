import 'package:flutter/material.dart';

import '../models/education.dart';
import '../models/experience.dart';
import '../models/language.dart';
import '../models/portfolio_project.dart';
import '../models/profile.dart';
import '../models/skill.dart';
import '../models/skill_category.dart';

/// Fonte central de dados usados pelas telas do projeto.
///
/// Essas informações são utilizadas para popular as diferentes seções do aplicativo e raramente precisam ser alteradas, apenas quando há atualizações relevantes no portfólio ou nos dados pessoais do desenvolvedor.
///
/// Parâmetros: esta classe de dados não recebe parâmetros.
abstract final class PortfolioData {
  static const String certificationsUrl =
      'https://www.linkedin.com/in/kainato/details/certifications/';
  static const Profile profile = Profile(
    name: 'Caio “Kainato” Calado',
    role: 'Gerente de Projetos de TI',
    location: 'Jaboatão dos Guararapes, PE',
    availability: 'Disponível',
    workPreference: 'Aceita remoto',
    email: 'caiocaladaraujo@gmail.com',
    phone: '+55 (81) 99211-3718',
    website: 'https://kainato.github.io/portfolio',
    summary:
        'Sou desenvolvedor Flutter com mais de 6 anos criando aplicações para Android, iOS e Web. Contribuí para produtos clínicos usados em 9 unidades, liderei equipes de 4 a 6 pessoas e ajudei a reduzir a geração de relatórios de uma semana para menos de 5 minutos. Tenho experiência com arquitetura, APIs REST, testes, publicação mobile e gestão ágil.',
    resumeAsset: 'assets/home/curriculo_caio_calado.pdf',
    shareTitle: 'Perfil de Caio “Kainato” Calado',
    quote: '“A arte de fazer o complexo parecer fácil no primeiro clique.”',
  );

  static const List<Education> education = [
    Education(
      course: 'Análise e Desenvolvimento de Sistemas',
      institution: 'Universidade Tiradentes',
      startYear: 2022,
    ),
    Education(
      course: 'Ciência da Computação',
      institution: 'CESAR School',
      startYear: 2020,
    ),
  ];

  static const List<Language> languages = [
    Language(name: 'Português', level: 'Nativo'),
    Language(name: 'Inglês', level: 'Intermediário'),
    Language(name: 'Espanhol', level: 'Básico'),
  ];

  static const List<String> profileSkills = [
    'Flutter',
    'Dart',
    'PHP',
    'Laravel',
    'Filament',
    'React',
    'Docusaurus',
    'Android',
    'iOS',
    'Web',
    'Clean Architecture',
    'APIs REST',
  ];

  static const List<SkillCategory> skillsCategories = [
    SkillCategory(
      name: 'Mobile & Frontend',
      description: 'Desenvolvimento multiplataforma e interfaces modernas',
      icon: Icons.phone_iphone_rounded,
      skills: [
        Skill(
          name: 'Flutter',
          color: Color(0xFF02569B),
          url: 'https://flutter.dev',
        ),
        Skill(name: 'Dart', color: Color(0xFF0175C2), url: 'https://dart.dev'),
        Skill(
          name: 'Provider',
          color: Color(0xFF13B9FD),
          url: 'https://pub.dev/packages/provider',
        ),
        Skill(
          name: 'MobX',
          color: Color(0xFFFF9955),
          url: 'https://pub.dev/packages/mobx',
        ),
        Skill(
          name: 'GetX',
          color: Color(0xFF8A2BE2),
          url: 'https://pub.dev/packages/get',
        ),
        Skill(
          name: 'Riverpod',
          color: Color(0xFF1565C0),
          url: 'https://riverpod.dev',
        ),
        Skill(name: 'Android & iOS', color: Color(0xFF3DDC84)),
        Skill(name: 'Flutter Web', color: Color(0xFF02569B)),
      ],
    ),
    SkillCategory(
      name: 'Backend & Dashboards',
      description: 'Servidores, APIs e painéis administrativos',
      icon: Icons.storage_rounded,
      skills: [
        Skill(name: 'Clean Architecture', color: Color(0xFF455A64)),
        Skill(name: 'MVVM', color: Color(0xFF607D8B)),
        Skill(name: 'SOLID & Clean Code', color: Color(0xFF546E7A)),
        Skill(
          name: 'Laravel',
          color: Color(0xFFFF2D20),
          url: 'https://laravel.com',
        ),
        Skill(
          name: 'Filament',
          color: Color(0xFFE38A01),
          url: 'https://filamentphp.com',
        ),
        Skill(
          name: 'PHP',
          color: Color(0xFF777BB4),
          url: 'https://www.php.net',
        ),
        Skill(
          name: 'REST API',
          color: Color(0xFF6A1B9A),
          url: 'https://restfulapi.net',
        ),
        Skill(
          name: 'MySQL',
          color: Color(0xFF00758F),
          url: 'https://www.mysql.com',
        ),
      ],
    ),
    SkillCategory(
      name: 'Dados & Cloud',
      description: 'Armazenamento, autenticação e infraestrutura em nuvem',
      icon: Icons.cloud_rounded,
      skills: [
        Skill(
          name: 'Firebase',
          color: Color(0xFFFFCA28),
          onColor: Colors.black,
          url: 'https://firebase.google.com',
        ),
        Skill(
          name: 'Supabase',
          color: Color(0xFF3ECF8E),
          onColor: Colors.black,
          url: 'https://supabase.com',
        ),
      ],
    ),
    SkillCategory(
      name: 'Publicação & Ferramentas',
      description: 'Versionamento, CI/CD e ferramentas de desenvolvimento',
      icon: Icons.construction_rounded,
      skills: [
        Skill(
          name: 'Git',
          color: Color(0xFFF05032),
          url: 'https://git-scm.com',
        ),
        Skill(
          name: 'GitHub',
          color: Color(0xFF333333),
          url: 'https://github.com',
        ),
        Skill(
          name: 'Figma',
          color: Color(0xFFF24E1E),
          url: 'https://www.figma.com',
        ),
        Skill(name: 'Testes unitários e de widget', color: Color(0xFF00897B)),
        Skill(
          name: 'GitHub Actions',
          color: Color(0xFF333333),
          url: 'https://github.com/features/actions',
        ),
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Gerente de Projetos de TI',
      company: 'Amigo Tech / Clínica Mundos',
      period: '07/2025 até 05/2026',
      duration: '10 meses',
      description:
          'Liderei o planejamento, o escopo e a entrega dos projetos de desenvolvimento Flutter Mundos Portaria e Mundos Mobile para a rede de clínicas. Desenvolvi o app Mundos Portaria, automatizando a consulta das listas diárias de pacientes e o registro de status de atendimento (chegada, recepção, falta e pendência). Implementei fluxos de autenticação e de registro de evoluções terapêuticas no Mundos Mobile, aplicativo de uso diário nas unidades.',
    ),
    Experience(
      role: 'Desenvolvedor de Software',
      company: 'Amigo Tech / Clínica Mundos',
      period: '11/2024 até 05/2026',
      duration: '1 ano e 6 meses',
      description:
          'Colaborei e desenvolvi o TeaTech, plataforma web unificada em Laravel e Filament que substituiu processos em papel por uma solução digital usada em 9 unidades, com mais de 3.000 perfis ativos. Reduzi o tempo de geração de relatórios financeiros e terapêuticos de cerca de uma semana para menos de 5 minutos com a implementação do TeaTech. Realizei manutenções evolutivas e corretivas nos apps Flutter Mundos Mobile e Mundos Portaria, criando a funcionalidade de anamneses integrada ao registro de evoluções terapêuticas.',
    ),
    Experience(
      role: 'Desenvolvedor de Software',
      company: 'TiTa Therapy',
      period: '11/2021 até 11/2024',
      duration: '3 anos',
      description:
          'Desenvolvi soluções em Flutter para uma plataforma clínica voltada ao atendimento de pessoas autistas, atuando no frontend e na integração com APIs REST. Implementei formulários complexos com regras avançadas de validação para evoluções terapêuticas, anamneses, prontuários, PDIs e planejamentos de terapia. Estruturei as operações iniciais de cadastro e manutenção de registros com Dart, Provider e MobX, em colaboração com equipes multidisciplinares.',
    ),
    Experience(
      role: 'Programador de Sistemas da Informação',
      company: 'TiTa Therapy',
      period: '02/2020 até 11/2024',
      duration: '4 anos e 9 meses',
      description:
          'Conduzi a reescrita da lógica, do frontend e da arquitetura do sistema completo, eliminando dívidas técnicas e estruturando fluxos de UI/UX utilizados até hoje. Desenvolvi, mantive e publiquei aplicações multiplataforma (Android, iOS e web) para cerca de 10 clínicas, com mais de 2.000 usuários ativos, reduzindo o tempo de geração de relatórios de 2 semanas para 1 dia. Estabeleci rotinas de versionamento com entregas quinzenais cadenciadas de novas funcionalidades e correções, e implementei formulários complexos para fluxos clínicos.',
    ),
  ];

  static const List<PortfolioProject> projects = [
    PortfolioProject(
      order: '01',
      title: 'Anti-UX Quest',
      subtitle: 'Jogo Flutter com 12 fases publicado para Web.',
      stack: 'Flutter • Dart • Clean Architecture',
      description:
          'Jogo independente estruturado por feature em camadas de domínio, dados e apresentação, com build publicado na Web.',
      tags: ['Flutter', 'Dart', 'Clean Architecture', 'Flutter Web'],
      challenge:
          'Criar um jogo completo com escopo organizado e estrutura preparada para evoluir por fases.',
      solution:
          'Implementei 12 fases em Flutter, organizando cada feature com separação entre domínio, dados e apresentação.',
      impact: 'Jogo publicado na Web com 12 fases.',
    ),
    PortfolioProject(
      order: '02',
      title: 'Portfólio Flutter Web',
      subtitle: 'Portfólio responsivo com Riverpod e temas claro e escuro.',
      stack: 'Flutter Web • Riverpod • GitHub Actions',
      description:
          'Aplicação publicada no GitHub Pages para apresentar experiência, projetos e competências, com automação de build e publicação e testes unitários e de widget.',
      period: 'Jun/2026 – atual',
      repositoryUrl: 'https://github.com/Kainato/kainato_portfolio',
      demoUrl: 'https://kainato.github.io/portfolio',
      tags: ['Flutter Web', 'Riverpod', 'GitHub Actions', 'Testes'],
      challenge:
          'Apresentar trajetória e projetos em uma experiência web acessível, responsiva e fácil de manter.',
      solution:
          'Desenvolvi a aplicação em Flutter Web com Riverpod, tema claro/escuro e pipelines no GitHub Actions.',
      impact: 'Publicado em kainato.github.io/portfolio.',
    ),
    PortfolioProject(
      order: '03',
      title: 'Teatec — Amigo Tech & Clínica Mundos',
      subtitle:
          'Plataforma web para digitalizar processos e unificar sistemas da Clínica Mundos.',
      stack: 'Web • Laravel • Filament PHP',
      description:
          'Na atuação junto à Amigo Tech e à Clínica Mundos, colaborei no desenvolvimento da '
          'Teatec, migrando processos em papel e centralizando 3 sistemas antigos em uma única '
          'solução. A unificação acelerou a geração de relatórios e métricas da clínica.',
      period: 'Nov/2024 – Mai/2026',
      url:
          'https://sites.google.com/view/portifolio-caio-calado/projetos/teatec-amigo-tech',
      tags: ['Laravel', 'Filament PHP', 'Web', 'Digitalização de processos'],
      challenge:
          'Processos em papel e informações distribuídas em três sistemas antigos dificultavam a operação e a geração de relatórios.',
      solution:
          'Colaboração no desenvolvimento de uma plataforma web que centralizou os sistemas e digitalizou os processos da clínica.',
      impact:
          'A centralização acelerou a geração de relatórios e métricas para a Clínica Mundos.',
    ),
    PortfolioProject(
      order: '04',
      title: 'App Corporativo — Clínica Mundos',
      subtitle: 'Aplicativo mobile das filiais integrado à plataforma Teatech.',
      stack: 'Flutter • GetX • REST API',
      description:
          'Na Amigo Tech / Clínica Mundos, construí e implementei funcionalidades mobile para '
          'o aplicativo corporativo usado pelas filiais. A integração com a Teatech é feita via '
          'APIs REST, com GetX para gerenciamento de estado e navegação.',
    ),
    PortfolioProject(
      order: '05',
      title: 'TiTa Therapy',
      subtitle: 'Plataforma cross-platform para redes de clínicas de terapia.',
      stack: 'Flutter • MobX • Provider',
      description:
          'Construção e manutenção da plataforma principal da startup para mobile e web, usada '
          'diariamente por mais de 10 redes de clínicas e suas filiais. Arquitetura reativa com '
          'MobX e Provider, integração com APIs REST e publicação nas lojas Google Play e App Store.',
      period: 'Fev/2020 – Nov/2024',
      url:
          'https://sites.google.com/view/portifolio-caio-calado/projetos/tita-therapy',
      tags: ['Flutter', 'Dart', 'MobX', 'Provider', 'REST API', 'Figma'],
      challenge:
          'Manter uma plataforma de atendimento usada diariamente por múltiplas redes de clínicas em dispositivos móveis e web.',
      solution:
          'Construção e manutenção do produto cross-platform em Flutter, com arquitetura reativa, integração REST e rotinas de publicação nas lojas.',
      impact:
          'A plataforma atendia mais de 10 redes de clínicas e suas filiais.',
    ),
    PortfolioProject(
      order: '06',
      title: 'Dart Lab',
      subtitle:
          'Laboratório de programação dedicado a algoritmos, estruturas de dados e performance em Dart.',
      stack: 'Dart • Algoritmos • Estruturas de dados',
      description:
          'Ambiente de pesquisa e prática em engenharia de software no ecossistema Dart, com '
          'implementações de algoritmos avançados e estruturas de dados otimizadas.',
      url: 'https://github.com/Kainato/dart_lab',
    ),
    PortfolioProject(
      order: '07',
      title: 'Bibliotech',
      subtitle:
          'Plataforma de documentação técnica que organiza cursos, aprendizados e boas práticas.',
      stack: 'Docusaurus • React • Markdown • Vercel',
      description:
          'Documentação escalável publicada em produção para catalogar cursos, aprendizados, '
          'notas de desenvolvimento e boas práticas. O versionamento segue conceitos de GitOps.',
      url: 'https://bibliotech-three.vercel.app/',
    ),
    PortfolioProject(
      order: '08',
      title: 'Este portfólio',
      subtitle:
          'Portfólio profissional responsivo que reúne trajetória, projetos e métricas de impacto.',
      stack: 'Flutter Web • HTML/CSS • Git • GitHub Pages',
      description:
          'Aplicação web responsiva desenvolvida para centralizar o histórico profissional, os '
          'projetos e seus resultados, com publicação contínua via GitHub Pages.',
      url: 'https://github.com/Kainato/kainato_portfolio',
    ),
  ];
}
