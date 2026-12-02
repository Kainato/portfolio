# AGENTS.md

## Project

Personal portfolio of Caio Calado (Kainato), Flutter Developer.

Flutter Web, deployed to GitHub Pages at https://kainato.github.io/portfolio/ via GitHub Actions.

This is a FULL REWRITE: the goal is to match the designs in /design pixel-close.

## Commands

- flutter pub get

- flutter analyze

- flutter test

- flutter run -d chrome

- flutter build web --release --wasm --base-href /portfolio/

## Sources of truth

- Layout and visual style: /design/<screen>/screen.png (code.html is reference only for spacing/structure).

- Design tokens: prose sections of /design/DESIGN.md. Colors: #0B0F17 (background), #121826 (surface), #1A2234 (elevated), #1F2937 (border), #22D3EE (primary), #67E8F9 (primary hover), #A3E635 (status only), #F9FAFB (text), #9CA3AF (muted text), #4B5563 (subtle). Ignore the YAML color tokens at the top of DESIGN.md.

- Fonts: Space Grotesk (headlines), Inter (body), JetBrains Mono (labels, code, section titles like "// projects").

- Content: /design/cv.md is the ONLY source for text, names, roles, dates, metrics, technologies and languages.

## Content rules

- NEVER copy text, names, emails, domains, metrics, dates or technologies from the Stitch files: they contain fabricated content.

- If a layout slot has no matching fact in cv.md, remove the slot or ask me. Never invent numbers.

- Remove fake decorations: latency, weather, uptime, version numbers, "Log in", "Book intro".

- Code snippets displayed in the UI must be real Dart code from this repository.

- Contact: caiocaladaraujo@gmail.com, linkedin.com/in/kainato, github.com/Kainato. Domain: kainato.github.io/portfolio.

## Tech stack

- flutter_riverpod (locale state), go_router with usePathUrlStrategy, google_fonts, flutter_localizations + gen-l10n (ARB files, PT and EN), url_launcher.

- Dark theme only for now. No other state management or UI kits.

- NEVER use WebView/HtmlElementView or copy HTML/CSS. Everything is Flutter widgets.

## Architecture

lib/

  main.dart

  app.dart                      # MaterialApp.router

  core/

    theme/                      # AppColors, AppTypography, AppSpacing, ThemeExtension, AppTheme

    router/                     # go_router config + routes

    l10n/                       # ARB files (app_pt.arb, app_en.arb)

    content/                    # portfolio_content.dart (typed data from cv.md) + models/

    widgets/                    # shared design-system widgets

    utils/                      # breakpoints, link launcher

  features/

    home/

    case_study_tita/

    case_study_mundos/

    experience/

    not_found/

  (each feature: presentation/pages + presentation/widgets)

## Code rules

- No hex colors or TextStyles inside widgets: always use the theme.

- No hardcoded user-facing strings: use l10n; project/experience content comes from core/content.

- Breakpoints: mobile < 600, tablet < 1024, desktop >= 1024. Every page must work on all three.

- const constructors, small widgets, dispose controllers, check mounted after async.

- Accessibility: SelectionArea for text, Semantics on images/buttons, keyboard focus, respect reduced motion.

## Workflow

- One phase at a time; stop and summarize changed files at the end of each phase.

- Run flutter analyze and flutter test before finishing each phase; fix all issues.

- Explain any new dependency before adding it.