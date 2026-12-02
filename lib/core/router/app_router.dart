import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/case_study_mundos/presentation/pages/mundos_page.dart';
import '../../features/case_study_tita/presentation/pages/tita_therapy_page.dart';
import '../../features/experience/presentation/pages/experience_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/not_found/presentation/pages/not_found_page.dart';
import '../../features/dev_components/presentation/pages/component_showcase_page.dart';

final routerProvider = Provider<GoRouter>((ref) => appRouter);

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/projects/tita-therapy',
      builder: (context, state) => const TitaTherapyPage(),
    ),
    GoRoute(
      path: '/projects/mundos',
      builder: (context, state) => const MundosPage(),
    ),
    GoRoute(
      path: '/experience',
      builder: (context, state) => const ExperiencePage(),
    ),
    GoRoute(
      path: '/dev/components',
      builder: (context, state) => const ComponentShowcasePage(),
    ),
  ],
  errorBuilder: (context, state) => const NotFoundPage(),
);
