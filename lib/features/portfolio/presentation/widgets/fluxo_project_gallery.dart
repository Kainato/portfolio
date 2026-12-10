import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';

@immutable
class VisualStudy {
  const VisualStudy({
    required this.asset,
    required this.titlePt,
    required this.titleEn,
    required this.descriptionPt,
    required this.descriptionEn,
    required this.directionsPt,
    required this.directionsEn,
    required this.altPt,
    required this.altEn,
  });

  final String asset;
  final String titlePt;
  final String titleEn;
  final String descriptionPt;
  final String descriptionEn;
  final List<String> directionsPt;
  final List<String> directionsEn;
  final String altPt;
  final String altEn;
}

const fluxoVisualStudies = <VisualStudy>[
  VisualStudy(
    asset: 'assets/fluxo_studies/patio.webp',
    titlePt: 'Casa Pátio',
    titleEn: 'Patio House',
    descriptionPt:
        'Uma casa em que a luz atravessa a madeira e muda a leitura do concreto ao longo do dia.',
    descriptionEn:
        'A house where light crosses wood and changes the reading of concrete throughout the day.',
    directionsPt: [
      'Visualização de interiores',
      'Luz natural e materiais',
      'Composição arquitetônica',
    ],
    directionsEn: [
      'Interior visualization',
      'Natural light and materials',
      'Architectural composition',
    ],
    altPt: 'Sala de madeira e concreto aberta para um pátio ensolarado',
    altEn: 'Wood and concrete room open to a sunny patio',
  ),
  VisualStudy(
    asset: 'assets/fluxo_studies/corrente.webp',
    titlePt: 'Corrente Azul',
    titleEn: 'Blue Current',
    descriptionPt:
        'Um estudo de movimento coletivo. O cardume se dobra em espiral conforme atravessa um feixe de luz.',
    descriptionEn:
        'A study of collective movement. The shoal bends into a spiral as it crosses a beam of light.',
    directionsPt: [
      'Direção de arte subaquática',
      'Composição de partículas',
      'Luz volumétrica',
    ],
    directionsEn: [
      'Underwater art direction',
      'Particle composition',
      'Volumetric light',
    ],
    altPt: 'Cardume prateado em espiral no fundo do mar',
    altEn: 'Silver shoal spiraling underwater',
  ),
  VisualStudy(
    asset: 'assets/fluxo_studies/relevo.webp',
    titlePt: 'Relevo Vivo',
    titleEn: 'Living Relief',
    descriptionPt:
        'Uma paisagem de cubos escuros atravessada por uma onda de luz violeta e âmbar.',
    descriptionEn:
        'A landscape of dark cubes crossed by a violet and amber wave of light.',
    directionsPt: [
      'Geometria modular',
      'Visualização de ondas',
      'Cor e profundidade',
    ],
    directionsEn: ['Modular geometry', 'Wave visualization', 'Color and depth'],
    altPt: 'Terreno de cubos com uma onda violeta e laranja',
    altEn: 'Cube terrain crossed by a violet and orange wave',
  ),
  VisualStudy(
    asset: 'assets/fluxo_studies/orvalho.webp',
    titlePt: 'Orvalho Óptico',
    titleEn: 'Optical Dew',
    descriptionPt:
        'Uma escultura líquida suspensa sobre basalto, com luz ciano refratada nas bordas.',
    descriptionEn:
        'A liquid sculpture suspended over basalt, with cyan light refracted along its edges.',
    directionsPt: [
      'Estudo de refração',
      'Materiais translúcidos',
      'Iluminação de estúdio',
    ],
    directionsEn: [
      'Refraction study',
      'Translucent materials',
      'Studio lighting',
    ],
    altPt: 'Escultura de vidro azul sobre uma base de basalto',
    altEn: 'Blue glass sculpture over a basalt base',
  ),
];

class FluxoProjectGallery extends StatefulWidget {
  const FluxoProjectGallery({super.key, required this.isEnglish});

  final bool isEnglish;

  @override
  State<FluxoProjectGallery> createState() => _FluxoProjectGalleryState();
}

class _FluxoProjectGalleryState extends State<FluxoProjectGallery> {
  int _index = 0;
  bool _detail = false;

  VisualStudy get study => fluxoVisualStudies[_index];

  String get title => widget.isEnglish ? study.titleEn : study.titlePt;
  String get description =>
      widget.isEnglish ? study.descriptionEn : study.descriptionPt;
  List<String> get directions =>
      widget.isEnglish ? study.directionsEn : study.directionsPt;
  String get alt => widget.isEnglish ? study.altEn : study.altPt;

  void _select(int index) {
    setState(() {
      _index = index.clamp(0, fluxoVisualStudies.length - 1);
      _detail = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < HudTokens.tabletBreakpoint;
        final copy = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: text.headlineLg.copyWith(color: colors.onSurface),
            ),
            const SizedBox(height: HudTokens.gutterSm),
            Text(
              description,
              style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: HudTokens.gutterLg),
            Text(
              widget.isEnglish ? 'Visual direction' : 'Direção visual',
              style: text.labelLg.copyWith(color: colors.onSurface),
            ),
            const SizedBox(height: HudTokens.gutterXs),
            for (final direction in directions)
              Padding(
                padding: const EdgeInsets.only(bottom: HudTokens.gutterXs),
                child: Text(
                  '• $direction',
                  style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            const SizedBox(height: HudTokens.gutterMd),
            OutlinedButton.icon(
              onPressed: () => _openViewer(context),
              icon: const Icon(Icons.zoom_out_map, size: 18),
              label: Text(widget.isEnglish ? 'Explore scene' : 'Explorar cena'),
            ),
          ],
        );

        final gallery = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              label: alt,
              image: true,
              child: Material(
                color: colors.surfaceContainerLow,
                child: InkWell(
                  onTap: () => _openViewer(context),
                  child: AspectRatio(
                    aspectRatio: 1.65,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(HudTokens.radiusMd),
                      child: AnimatedScale(
                        scale: _detail ? 1.32 : 1,
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : const Duration(milliseconds: 280),
                        alignment: Alignment.center,
                        child: Image.asset(
                          study.asset,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              _ImageError(isEnglish: widget.isEnglish),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: HudTokens.gutterXs),
            Row(
              children: [
                _Thumb(
                  asset: study.asset,
                  selected: !_detail,
                  label: widget.isEnglish ? 'General view' : 'Vista geral',
                  onTap: () => setState(() => _detail = false),
                ),
                const SizedBox(width: HudTokens.gutterXs),
                _Thumb(
                  asset: study.asset,
                  selected: _detail,
                  label: widget.isEnglish ? 'Detail' : 'Detalhe',
                  detail: true,
                  onTap: () => setState(() => _detail = true),
                ),
                const Spacer(),
                Text(
                  '${_index + 1} / ${fluxoVisualStudies.length}',
                  style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ],
        );

        final dots = Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            fluxoVisualStudies.length,
            (index) => IconButton(
              key: ValueKey('study-dot-$index'),
              constraints: const BoxConstraints.tightFor(width: 36, height: 36),
              padding: EdgeInsets.zero,
              tooltip: widget.isEnglish
                  ? fluxoVisualStudies[index].titleEn
                  : fluxoVisualStudies[index].titlePt,
              onPressed: () => _select(index),
              icon: Container(
                width: index == _index ? 16 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: index == _index ? colors.primary : colors.outline,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        );

        final navigation = compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  dots,
                  const SizedBox(height: HudTokens.gutterXs),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _index == 0
                              ? null
                              : () => _select(_index - 1),
                          child: Text(
                            widget.isEnglish ? 'Previous' : 'Anterior',
                          ),
                        ),
                      ),
                      const SizedBox(width: HudTokens.gutterSm),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _index == fluxoVisualStudies.length - 1
                              ? null
                              : () => _select(_index + 1),
                          child: Text(widget.isEnglish ? 'Next' : 'Próximo'),
                        ),
                      ),
                    ],
                  ),
                ],
              )
            : Row(
                children: [
                  OutlinedButton(
                    onPressed: _index == 0 ? null : () => _select(_index - 1),
                    child: Text(widget.isEnglish ? 'Previous' : 'Anterior'),
                  ),
                  const Spacer(),
                  dots,
                  const Spacer(),
                  OutlinedButton(
                    onPressed: _index == fluxoVisualStudies.length - 1
                        ? null
                        : () => _select(_index + 1),
                    child: Text(widget.isEnglish ? 'Next' : 'Próximo'),
                  ),
                ],
              );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.isEnglish ? 'Recent studies' : 'Projetos recentes',
              style: text.labelLg.copyWith(color: colors.primary),
            ),
            const SizedBox(height: HudTokens.gutterMd),
            if (compact) ...[
              gallery,
              const SizedBox(height: HudTokens.gutterLg),
              copy,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 36, child: copy),
                  const SizedBox(width: HudTokens.gutterXl),
                  Expanded(flex: 64, child: gallery),
                ],
              ),
            const SizedBox(height: HudTokens.gutterLg),
            navigation,
          ],
        );
      },
    );
  }

  Future<void> _openViewer(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        insetPadding: const EdgeInsets.all(12),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000, maxHeight: 720),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HudTokens.gutterSm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(title, style: context.hudText.titleMd),
                    ),
                    IconButton(
                      autofocus: true,
                      tooltip: widget.isEnglish ? 'Close' : 'Fechar',
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Flexible(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 2.5,
                  panEnabled: true,
                  child: Image.asset(
                    study.asset,
                    fit: BoxFit.contain,
                    semanticLabel: alt,
                    errorBuilder: (_, _, _) =>
                        _ImageError(isEnglish: widget.isEnglish),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({
    required this.asset,
    required this.selected,
    required this.label,
    required this.onTap,
    this.detail = false,
  });
  final String asset;
  final bool selected;
  final String label;
  final VoidCallback onTap;
  final bool detail;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: OutlinedButton(
        key: ValueKey(detail ? 'detail-thumb' : 'general-thumb'),
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          side: BorderSide(
            color: selected ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: SizedBox(
          width: 68,
          height: 38,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(HudTokens.radiusSm),
            child: detail
                ? Transform.scale(
                    scale: 1.75,
                    alignment: Alignment.center,
                    child: Image.asset(asset, fit: BoxFit.cover),
                  )
                : Image.asset(asset, fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}

class _ImageError extends StatelessWidget {
  const _ImageError({required this.isEnglish});
  final bool isEnglish;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return ColoredBox(
      color: colors.surfaceContainerHigh,
      child: Center(
        child: Text(
          isEnglish ? 'Image unavailable' : 'Imagem indisponível',
          style: context.hudText.bodySm,
        ),
      ),
    );
  }
}
