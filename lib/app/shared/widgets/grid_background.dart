import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// Paints the restrained 32px engineering grid behind its child.
class GridBackground extends StatelessWidget {
  const GridBackground({
    super.key,
    required this.child,
    this.cellSize = 32,
    this.lineColor,
  }) : assert(cellSize > 0);

  final Widget child;
  final double cellSize;
  final Color? lineColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    return CustomPaint(
      painter: _GridPainter(
        cellSize: cellSize,
        color:
            lineColor ?? tokens?.gridLine ?? theme.colorScheme.outlineVariant,
      ),
      child: child,
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter({required this.cellSize, required this.color});

  final double cellSize;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (var x = 0.0; x <= size.width; x += cellSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y <= size.height; y += cellSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      cellSize != oldDelegate.cellSize || color != oldDelegate.color;
}
