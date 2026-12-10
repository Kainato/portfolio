import 'dart:math' as math;

import 'package:flutter/material.dart';

class IridescentSphere extends StatefulWidget {
  const IridescentSphere({super.key, this.compact = false});

  final bool compact;

  @override
  State<IridescentSphere> createState() => _IridescentSphereState();
}

class _IridescentSphereState extends State<IridescentSphere> {
  Offset _pointer = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return ExcludeSemantics(
      child: IgnorePointer(
        child: MouseRegion(
          onHover: (event) {
            if (reduceMotion) return;
            final box = context.findRenderObject() as RenderBox?;
            if (box == null) return;
            final local = box.globalToLocal(event.position);
            setState(() {
              _pointer = Offset(
                ((local.dx / box.size.width) * 2 - 1).clamp(-1.0, 1.0),
                ((local.dy / box.size.height) * 2 - 1).clamp(-1.0, 1.0),
              );
            });
          },
          onExit: (_) {
            if (mounted) setState(() => _pointer = Offset.zero);
          },
          child: CustomPaint(
            painter: _IridescentSpherePainter(
              time: 0,
              pointer: _pointer,
              compact: widget.compact,
            ),
          ),
        ),
      ),
    );
  }
}

class _IridescentSpherePainter extends CustomPainter {
  _IridescentSpherePainter({
    required this.time,
    required this.pointer,
    required this.compact,
  });

  final double time;
  final Offset pointer;
  final bool compact;

  @override
  void paint(Canvas canvas, Size size) {
    final shortest = math.min(size.width, size.height);
    final radius = compact ? shortest * 0.34 : shortest * 0.38;
    final center = Offset(
      size.width * (compact ? 0.52 : 0.52) + pointer.dx * radius * 0.035,
      size.height * (compact ? 0.48 : 0.50) + pointer.dy * radius * 0.035,
    );

    final glow = Paint()
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.18)
      ..color = const Color(0x55B4ACFF);
    canvas.drawCircle(center, radius * 1.08, glow);

    final gradient = RadialGradient(
      center: Alignment(-0.42 + pointer.dx * 0.12, -0.48 + pointer.dy * 0.12),
      radius: 0.92,
      colors: const [
        Color(0xFFFFF8FF),
        Color(0xFFD8D8F5),
        Color(0xFFB4ACFF),
        Color(0xFF5A63C9),
        Color(0xFF24145F),
      ],
      stops: const [0.0, 0.24, 0.48, 0.76, 1.0],
    );

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = gradient.createShader(
          Rect.fromCircle(center: center, radius: radius),
        ),
    );

    final sweep = (time * math.pi * 2);
    final ribbonPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.2, radius * 0.018)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.012);

    for (var i = -3; i <= 3; i++) {
      final y =
          center.dy + i * radius * 0.23 + math.sin(sweep + i) * radius * 0.035;
      final path = Path()
        ..moveTo(center.dx - radius * 0.9, y)
        ..cubicTo(
          center.dx - radius * 0.35,
          y + math.sin(sweep + i) * radius * 0.18,
          center.dx + radius * 0.28,
          y - math.cos(sweep + i) * radius * 0.18,
          center.dx + radius * 0.9,
          y,
        );
      ribbonPaint.color = i.isEven
          ? const Color(0x66F7F7F7)
          : const Color(0x77C7C2FF);
      canvas.drawPath(path, ribbonPaint);
    }

    final highlight = Paint()
      ..shader =
          RadialGradient(
            colors: const [Color(0xCCFFFFFF), Color(0x00FFFFFF)],
          ).createShader(
            Rect.fromCircle(
              center: center - Offset(radius * 0.30, radius * 0.38),
              radius: radius * 0.28,
            ),
          );
    canvas.drawCircle(
      center - Offset(radius * 0.30, radius * 0.38),
      radius * 0.28,
      highlight,
    );

    final rim = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.0, radius * 0.018)
      ..color = const Color(0x66FFFFFF);
    canvas.drawCircle(center, radius * 0.96, rim);
  }

  @override
  bool shouldRepaint(covariant _IridescentSpherePainter oldDelegate) =>
      oldDelegate.time != time || oldDelegate.pointer != pointer;
}
