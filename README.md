# Portfólio | Caio “Kainato” Calado

Portfólio pessoal em Flutter Web, com interface inspirada em HUD de jogo (tema Aincrad). O site está publicado em [kainato.github.io/portfolio](https://kainato.github.io/portfolio).

## 🎯 Sobre o Projeto

Este repositório contém o código-fonte da página profissional de Caio Calado de Araújo. O conteúdo é lido de um currículo em Markdown (`assets/cv.md`). A interface adapta-se a celulares e desktops, oferece temas claro e escuro e pode ser usada em português ou inglês.

## ✨ Principais Funcionalidades

- 🧭 **Seções:** Perfil, Quest Log (experiência), Inventory (projetos) e Skill Tree (habilidades e certificações).
- 📱 **Layout responsivo:** No celular, um hub com portais abre cada seção em uma tela própria. No desktop, abas laterais alternam as seções.
- 🎨 **Tema e idioma:** Alternância entre claro/escuro e português/inglês, com localização via ARB.
- 💾 **Preferências persistidas:** Tema, idioma e seção selecionada são salvos com `SharedPreferences`.
- 🔗 **Links externos:** Abertura de projetos, LinkedIn, GitHub, e-mail e telefone via `url_launcher`.

## 🏛️ Arquitetura

O projeto segue arquitetura orientada a features, com estado gerenciado por Riverpod:

```text
lib/
├── main.dart                 # Carrega SharedPreferences e inicia o ProviderScope
├── app/                      # KainatoPortfolioApp (MaterialApp, tema, idioma)
├── core/
│   ├── theme/                # Tokens, cores, tipografia e tema HUD
│   ├── localization/         # AppLocale e HudStrings
│   └── external_links/       # Abertura de e-mail, telefone e URLs
├── l10n/                     # Arquivos ARB (pt e en) e código gerado
└── features/portfolio/
    ├── data/                 # AssetCvRepository e parser do cv.md
    ├── domain/               # Entidades (CvProfile) e contrato CvRepository
    └── presentation/
        ├── pages/            # PortfolioShellPage (escolhe mobile ou desktop)
        ├── desktop/          # DesktopHudShell com abas
        ├── mobile/           # Hub de portais e páginas de seção
        ├── panels/           # Perfil, quests, projetos e habilidades
        ├── widgets/          # Cards e controles reutilizáveis
        └── providers/        # Preferências, navegação e dados do CV
```

Os dados do perfil vêm de `assets/cv.md`. Os breakpoints ficam em `lib/core/theme/hud_tokens.dart`. As traduções da interface ficam em `lib/l10n/app_pt.arb` (modelo) e `lib/l10n/app_en.arb`.

## 🛠️ Stack Tecnológico

- Framework: Flutter (Dart, SDK ^3.11.1)
- Estado: `flutter_riverpod`
- Fontes: `google_fonts` (Rajdhani, Inter e JetBrains Mono)
- Persistência: `shared_preferences`
- Links: `url_launcher`
- Localização: `flutter_localizations` com `gen-l10n`
- Web: Flutter Web e GitHub Pages

## Build e publicação

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build web --release --base-href /portfolio/
```

Para atualizar a versão publicada pelo GitHub Pages, copie o conteúdo de `build/web/` para `docs/`.

## 📬 Contato

- GitHub: [@Kainato](https://github.com/Kainato)
- LinkedIn: [Caio Kainato Calado](https://www.linkedin.com/in/kainato)
- E-mail: [caiocaladaraujo@gmail.com](mailto:caiocaladaraujo@gmail.com)
