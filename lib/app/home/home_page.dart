import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/app/home/sections/profile_header.dart';
import 'package:kainato_portfolio/app/home/sections/profile_tabs_section.dart';
import 'package:kainato_portfolio/app/home/sections/share_footer.dart';
import 'package:kainato_portfolio/core/localization/app_language.dart';
import 'package:kainato_portfolio/core/theme/theme_mode_controller.dart';
import 'package:kainato_portfolio/widgets/base/scroll_reveal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surfaceContainerLow,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 154,
            child: DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: [colors.primary, colors.primaryContainer], begin: Alignment.topLeft, end: Alignment.bottomRight))),
          ),
          SafeArea(
            child: SelectionArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: _ProfileToolbar(
                            onThemeModeChanged:
                                ThemeModeController.instance.setMode,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ScrollReveal(
                          child: ProfileHeader(onContactTap: _openContact),
                        ),
                        const SizedBox(height: 16),
                        const ScrollReveal(child: ProfileTabsSection()),
                        const SizedBox(height: 16),
                        const ScrollReveal(child: ShareFooter()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openContact() =>
      openExternalUrl(context, 'mailto:caiocaladaraujo@gmail.com');
}

class _ProfileToolbar extends StatelessWidget {
  const _ProfileToolbar({required this.onThemeModeChanged});

  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: tr('Mudar tema'),
          onPressed: () {
            final current = ThemeModeController.instance.mode;
            final next = switch (current) {
              ThemeMode.system => ThemeMode.light,
              ThemeMode.light => ThemeMode.dark,
              ThemeMode.dark => ThemeMode.system,
            };
            onThemeModeChanged(next);
          },
          color: colors.onPrimary,
          icon: Icon(
            switch (ThemeModeController.instance.mode) {
              ThemeMode.system => Icons.brightness_auto_outlined,
              ThemeMode.light => Icons.light_mode_outlined,
              ThemeMode.dark => Icons.dark_mode_outlined,
            },
          ),
        ),
        PopupMenuButton<AppLanguage>(
          tooltip: tr('Selecionar idioma'),
          icon: Icon(Icons.language, color: colors.onPrimary),
          initialValue: AppLanguageController.instance.language,
          onSelected: AppLanguageController.instance.setLanguage,
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: AppLanguage.ptBr,
              child: Text('Português (Brasil)'),
            ),
            const PopupMenuItem(
              value: AppLanguage.enUs,
              child: Text('Inglês (EUA)'),
            ),
          ],
        ),
      ],
    );
  }
}
