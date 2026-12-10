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
├── main.dart                 # Carrega SharedPreferences e cv_en.json e inicia o ProviderScope
├── app/                      # KainatoPortfolioApp (MaterialApp, tema, idioma)
├── core/
│   ├── theme/                # hud_tokens (breakpoints e espaçamentos), cores, tipografia e tema HUD
│   ├── localization/         # AppLocale, HudStrings e carregamento de assets/cv_en.json
│   └── external_links/       # Abertura de e-mail, telefone e URLs
├── l10n/                     # app_pt.arb (modelo), app_en.arb e código gerado em generated/
└── features/portfolio/
    ├── data/                 # AssetCvRepository e CvMarkdownParser (lê assets/cv.md)
    ├── domain/               # Entidades (CvProfile) e contrato CvRepository
    └── presentation/
        ├── pages/            # PortfolioShellPage (escolhe mobile ou desktop)
        ├── desktop/          # DesktopHudShell com abas
        ├── mobile/           # Hub de portais e páginas de seção
        ├── panels/           # Perfil, quests, projetos e habilidades
        ├── widgets/          # Cards e controles reutilizáveis
        ├── helpers/          # Rótulos das seções
        └── providers/        # Preferências, navegação e dados do CV
```

Os dados do perfil vêm de `assets/cv.md`, e a versão em inglês vem do mapa `assets/cv_en.json` (PT → EN). Imagens ficam em `assets/home/` e fontes em `assets/fonts/`. Os breakpoints ficam em `lib/core/theme/hud_tokens.dart`. As traduções da interface ficam em `lib/l10n/app_pt.arb` (modelo) e `lib/l10n/app_en.arb`.

Antes de alterar conteúdo ou dependências entre arquivos, leia [CUIDADOS_E_DEPENDENCIAS.md](CUIDADOS_E_DEPENDENCIAS.md).

## ⚖️ Privacidade e Termos

- [Política de Privacidade](POLITICA_DE_PRIVACIDADE.md): o site não coleta dados pessoais e não usa rastreadores (LGPD).
- [Termos de Uso](TERMOS_DE_USO.md): regras de uso e limites de responsabilidade (CDC e Código Civil).

Os mesmos textos aparecem no rodapé do site. Ao alterá-los, atualize o arquivo Markdown e `lib/features/legal/legal_documents.dart` juntos.

## 🛠️ Stack Tecnológico

- Framework: Flutter (Dart, SDK ^3.11.1)
- Estado: `flutter_riverpod`
- Fontes: arquivos locais (Rajdhani, Inter e JetBrains Mono), licenciados pela SIL OFL 1.1
- Persistência: `shared_preferences`
- Links: `url_launcher`
- Localização: `flutter_localizations` com `gen-l10n`
- Web: Flutter Web e GitHub Pages
- Testes: `flutter_test` (parser do CV, HudStrings, preferências e widget da página)
- CI/CD: GitHub Actions (`.github/workflows/deploy.yml`), com analyze e test em todo push e PR, e deploy no GitHub Pages em push para `main`

## Build e publicação

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build web --release --base-href /portfolio/
```

Os testes ficam em `test/`: `core/localization` (traduções), `features/portfolio/data` (parser do `cv.md`), `features/portfolio/presentation` (preferências) e `portfolio_shell_widget_test.dart` (renderização da página).

A pasta `design/` contém protótipos HTML de referência e não entra no build.

## 📬 Contato

- GitHub: [@Kainato](https://github.com/Kainato)
- LinkedIn: [Caio Kainato Calado](https://www.linkedin.com/in/kainato)
- E-mail: [caiocaladaraujo@gmail.com](mailto:caiocaladaraujo@gmail.com)
