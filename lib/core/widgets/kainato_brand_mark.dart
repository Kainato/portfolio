import 'package:flutter/material.dart';

/// Reusable Kainato brand mark sourced from the local production asset.
///
/// [glowStrength] controls the violet-white luminous halo from 0 to 1.
class KainatoBrandMark extends StatelessWidget {
  const KainatoBrandMark({
    super.key,
    this.size = 96,
    this.glowStrength = 0.55,
    this.semanticLabel = 'Marca Kainato',
  }) : assert(size > 0),
       assert(glowStrength >= 0 && glowStrength <= 1);

  final double size;
  final double glowStrength;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final glow = glowStrength.clamp(0.0, 1.0);

    return Semantics(
      image: true,
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size * 0.035),
              boxShadow: glow == 0
                  ? null
                  : <BoxShadow>[
                      BoxShadow(
                        color: const Color(
                          0xFFB4ACFF,
                        ).withValues(alpha: 0.26 * glow),
                        blurRadius: 12 + 20 * glow,
                        spreadRadius: 2 * glow,
                      ),
                      BoxShadow(
                        color: const Color(
                          0xFFFFFFFF,
                        ).withValues(alpha: 0.12 * glow),
                        blurRadius: 28 * glow,
                        spreadRadius: -4 * glow,
                      ),
                    ],
            ),
            child: Image.asset(
              'assets/Kainato.png',
              width: size,
              height: size,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
          ),
        ),
      ),
    );
  }
}
