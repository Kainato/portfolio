import 'package:flutter/material.dart';
import 'package:kainato_portfolio/app/home/sections/contact_form_section.dart';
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
            child: ColoredBox(color: colors.primary),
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

  Future<void> _openContact() => showDialog<void>(
    context: context,
    builder: (_) => const Dialog(child: ContactFormSection()),
  );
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
            final next = current == ThemeMode.dark
                ? ThemeMode.light
                : ThemeMode.dark;
            onThemeModeChanged(next);
          },
          color: colors.onPrimary,
          icon: Icon(
            ThemeModeController.instance.mode == ThemeMode.dark
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined,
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
