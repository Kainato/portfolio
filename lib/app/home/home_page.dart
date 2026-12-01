import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/app/home/sections/profile_header.dart';
import 'package:kainato_portfolio/app/home/sections/profile_tabs_section.dart';
import 'package:kainato_portfolio/app/home/sections/share_footer.dart';
import 'package:kainato_portfolio/core/localization/app_language.dart';
import 'package:kainato_portfolio/core/theme/theme_mode_controller.dart';
import 'package:kainato_portfolio/widgets/base/scroll_reveal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.initialTabIndex = 0});

  final int initialTabIndex;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    AppLanguageController.instance.addListener(_onLanguageChanged);
  }

  @override
  void dispose() {
    AppLanguageController.instance.removeListener(_onLanguageChanged);
    super.dispose();
  }

  void _onLanguageChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surfaceContainerLow,
      body: Stack(
        children: [
          const Positioned.fill(child: _AmbientBackground()),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 154,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: Theme.of(context).brightness == Brightness.dark
                      ? const [
                          Color(0xFF0B1633),
                          Color(0xFF123B61),
                          Color(0xFF172554),
                        ]
                      : [
                          colors.primary,
                          Color.lerp(colors.primary, colors.tertiary, .22)!,
                          colors.primaryContainer,
                        ],
                ),
              ),
            ),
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
                          key: ValueKey('header-${AppLanguageController.instance.language}'),
                          child: ProfileHeader(onContactTap: _openContact),
                        ),
                        const SizedBox(height: 16),
                        ScrollReveal(
                          key: ValueKey('tabs-${AppLanguageController.instance.language}'),
                          child: ProfileTabsSection(
                            initialTabIndex: widget.initialTabIndex,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ScrollReveal(
                          key: ValueKey('share-${AppLanguageController.instance.language}'),
                          child: const ShareFooter(),
                        ),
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

/// Static gradients add depth without image assets, animation, or opacity layers.
class _AmbientBackground extends StatelessWidget {
  const _AmbientBackground();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final tint = colors.primary.withValues(alpha: dark ? .12 : .10);
    final secondary = colors.tertiary.withValues(alpha: dark ? .08 : .07);
    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(colors.surface, colors.primary, dark ? .08 : .035)!,
                colors.surface,
                Color.lerp(colors.surface, colors.tertiary, dark ? .045 : .025)!,
              ],
              stops: const [0, .52, 1],
            ),
          ),
        ),
        Positioned(
          top: -210,
          left: -170,
          child: _Glow(size: 560, color: tint),
        ),
        Positioned(
          top: 180,
          right: -250,
          child: _Glow(size: 600, color: secondary),
        ),
        Positioned(
          bottom: -300,
          left: 100,
          child: _Glow(size: 650, color: tint.withValues(alpha: .55)),
        ),
      ],
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    ),
  );
}

class _ProfileToolbar extends StatelessWidget {
  const _ProfileToolbar({required this.onThemeModeChanged});

  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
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
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF123B61),
            hoverColor: const Color(0xFFE2F7FF),
            shadowColor: const Color(0x5500182E),
            elevation: 4,
            enabledMouseCursor: SystemMouseCursors.click,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          icon: Icon(
            switch (ThemeModeController.instance.mode) {
              ThemeMode.system => Icons.brightness_auto_outlined,
              ThemeMode.light => Icons.light_mode_outlined,
              ThemeMode.dark => Icons.dark_mode_outlined,
            },
          ),
        ),
        const SizedBox(width: 14),
        PopupMenuButton<AppLanguage>(
          tooltip: tr('Selecionar idioma'),
          icon: const Icon(Icons.language),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF123B61),
            hoverColor: const Color(0xFFE2F7FF),
            shadowColor: const Color(0x5500182E),
            elevation: 4,
            enabledMouseCursor: SystemMouseCursors.click,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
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
