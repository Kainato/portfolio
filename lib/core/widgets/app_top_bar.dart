import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

@immutable
class AppNavItem {
  const AppNavItem({required this.label, required this.path});

  final String label;
  final String path;
}

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    required this.brand,
    required this.items,
    required this.selectedPath,
    required this.menuTooltip,
    required this.onNavigate,
    this.actions = const [],
    super.key,
  });

  final String brand;
  final List<AppNavItem> items;
  final String selectedPath;
  final String menuTooltip;
  final ValueChanged<AppNavItem> onNavigate;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(bottom: BorderSide(color: theme.colorScheme.outline)),
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterMobile,
                vertical: AppSpacing.sm,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) => Row(
                  children: [
                    Text(
                      brand,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    if (constraints.maxWidth < 600) ...[
                      for (final action in actions) action,
                      _MobileMenu(
                        items: items,
                        tooltip: menuTooltip,
                        onSelected: onNavigate,
                      ),
                    ]
                    else ...[
                      for (final item in items)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                          child: _DesktopNavButton(
                            item: item,
                            selected: selectedPath == item.path,
                            onPressed: () => onNavigate(item),
                          ),
                        ),
                      if (actions.isNotEmpty) const SizedBox(width: AppSpacing.sm),
                      ...actions,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopNavButton extends StatelessWidget {
  const _DesktopNavButton({
    required this.item,
    required this.selected,
    required this.onPressed,
  });

  final AppNavItem item;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: selected
            ? theme.colorScheme.primary
            : theme.textTheme.bodyMedium?.color,
        shape: RoundedRectangleBorder(borderRadius: AppRadii.microBorder),
      ),
      child: Text(item.label),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  const _MobileMenu({
    required this.items,
    required this.tooltip,
    required this.onSelected,
  });

  final List<AppNavItem> items;
  final String tooltip;
  final ValueChanged<AppNavItem> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<AppNavItem>(
        tooltip: tooltip,
        icon: const Icon(Icons.menu),
        onSelected: onSelected,
        itemBuilder: (context) => [
          for (final item in items)
            PopupMenuItem<AppNavItem>(
              value: item,
              child: Text(item.label),
            ),
        ],
      );
}
