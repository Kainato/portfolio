import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';

import '../../../core/localization/app_language.dart';

class LanguagesSection extends StatelessWidget {
  const LanguagesSection({super.key});

  @override
  Widget build(BuildContext context) => ProfileCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr('Idiomas'),
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 11),
        for (var i = 0; i < PortfolioData.languages.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == PortfolioData.languages.length - 1 ? 0 : 8,
            ),
            child: Row(
              children: [
                Expanded(child: Text(tr(PortfolioData.languages[i].name))),
                Text(
                  tr(PortfolioData.languages[i].level),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
