import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// Compact desktop navigation that switches to a bottom-sheet menu on mobile.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.brand,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.actions = const [],
    this.compactBreakpoint = 760,
  });

  final Widget brand;
  final List<AppTopBarDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<Widget> actions;
  final double compactBreakpoint;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = constraints.maxWidth < compactBreakpoint;
      final theme = Theme.of(context);
      final tokens = theme.extension<AppThemeTokens>();
      final colors = theme.colorScheme;

      return Container(
        height: compact ? 60 : 68,
        padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 28),
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border(
            bottom: BorderSide(
              color: tokens?.structuralBorder ?? colors.outlineVariant,
            ),
          ),
        ),
        child: Row(
          children: [
            Flexible(
              fit: FlexFit.loose,
              child: Align(alignment: Alignment.centerLeft, child: brand),
            ),
            if (compact) ...[
              const Spacer(),
              ...actions,
              IconButton(
                tooltip: 'Abrir navegação',
                icon: const Icon(Icons.menu),
                onPressed: () => _showMenu(context),
              ),
            ] else ...[
              const Spacer(),
              for (var i = 0; i < destinations.length; i++)
                _DesktopDestination(
                  destination: destinations[i],
                  selected: i == selectedIndex,
                  onTap: () => onDestinationSelected(i),
                ),
              const Spacer(),
              ...actions,
            ],
          ],
        ),
      );
    },
  );

  Future<void> _showMenu(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < destinations.length; i++)
            ListTile(
              title: Text(destinations[i].label),
              selected: i == selectedIndex,
              onTap: () {
                Navigator.of(sheetContext).pop();
                onDestinationSelected(i);
              },
            ),
        ],
      ),
    ),
  );
}

class AppTopBarDestination {
  const AppTopBarDestination({required this.label});

  final String label;
}

class _DesktopDestination extends StatelessWidget {
  const _DesktopDestination({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final AppTopBarDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final color = selected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                destination.label,
                style: (tokens?.labelCode ?? theme.textTheme.labelMedium)
                    ?.copyWith(color: color),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                height: 2,
                width: selected ? 24 : 0,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
