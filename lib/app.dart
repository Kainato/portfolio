import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/localization/app_language.dart';
import 'package:kainato_portfolio/core/routes/kp_routes.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';
import 'package:kainato_portfolio/core/theme/theme_mode_controller.dart';

/// Aplicação principal com roteamento compatível com URLs web.
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: Listenable.merge([
      ThemeModeController.instance,
      AppLanguageController.instance,
    ]),
    builder: (context, _) => MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Caio Calado de Araújo — Desenvolvedor de software',
      routerConfig: appRouter,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeModeController.instance.mode,
    ),
  );
}
