import 'package:go_router/go_router.dart';

import '../../app/home/home_page.dart';

/// Rotas do portfólio; os caminhos de conteúdo abrem a aba correspondente.
final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/projects/tita-therapy',
      builder: (context, state) => const HomePage(initialTabIndex: 1),
    ),
    GoRoute(
      path: '/projects/mundos',
      builder: (context, state) => const HomePage(initialTabIndex: 1),
    ),
    GoRoute(
      path: '/experience',
      builder: (context, state) => const HomePage(initialTabIndex: 0),
    ),
  ],
);
