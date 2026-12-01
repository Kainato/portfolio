import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';

import '../../../core/localization/app_language.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) => ProfileCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(tr('Formação'), style: _heading(context)),
        const SizedBox(height: 14),
        for (var i = 0; i < PortfolioData.education.length; i++) ...[
          Text(
            tr(PortfolioData.education[i].course),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            '${tr(PortfolioData.education[i].institution)} · '
            '${PortfolioData.education[i].startYear}–${PortfolioData.education[i].endYear} · '
            '${tr(PortfolioData.education[i].status)}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          if (i != PortfolioData.education.length - 1)
            const SizedBox(height: 13),
        ],
      ],
    ),
  );
}

TextStyle? _heading(BuildContext context) => Theme.of(
  context,
).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700);
