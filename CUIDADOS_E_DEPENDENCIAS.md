# Cuidados e dependências entre arquivos

Guia para alterar o projeto sem quebrar o conteúdo, as traduções ou o build. Leia antes de mexer em `assets/cv.md`, `assets/cv_en.json`, ARBs ou em tokens de layout.

## Mapa de dependências

```mermaid
graph LR
    CV["assets/cv.md"] --> REPO["AssetCvRepository"]
    REPO --> PARSER["CvMarkdownParser"]
    PARSER --> PROFILE["CvProfile"]
    PROFILE --> PROVIDER["cvProfileProvider"]
    PROVIDER --> SHELL["PortfolioShellPage"]
    SHELL --> UI["Painéis, cards e hub"]
    JSON["assets/cv_en.json"] --> MAIN["main.dart"]
    MAIN --> ENPROV["cvEnTranslationsProvider"]
    ENPROV --> HUD["HudStrings.translateCvText"]
    UI --> HUD
    ARB["l10n/app_pt.arb e app_en.arb"] --> GEN["flutter gen-l10n"]
    GEN --> HUD
    TOKENS["hud_tokens.dart"] --> SHELL
    TOKENS --> UI
    TESTS["test/"] -.-> PARSER
    TESTS -.-> HUD
```

## O que acontece se eu mudar `assets/cv.md`

| Mudança no `cv.md`                                                                                                                   | Efeito                                                                                                                        | O que fazer junto                                                                   |
| ------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| Editar texto em português (resumo, bullets, projetos)                                                                                | A versão PT muda na hora. A versão EN continua com o texto antigo, ou mostra o PT se a chave não existir.                     | Atualizar a chave correspondente em `assets/cv_en.json`                             |
| Alterar cargo, empresa ou período de experiência                                                                                     | Mesmo efeito acima para os campos traduzidos. Período "atual" marca a experiência como ativa.                                 | Atualizar `cv_en.json` e o teste de experiências                                    |
| Remover ou reescrever "anos", "mil downloads", "unidades" ou "perfis" no resumo ou nas experiências                                  | As métricas do HUD voltam para valores fixos (6+, 5K+, 9, 3K+) sem erro.                                                      | Manter a frase com o mesmo padrão, ou ajustar as regex em `cv_markdown_parser.dart` |
| Renomear ou remover um cabeçalho `##` de seção (RESUMO, EXPERIÊNCIA, PROJETOS, COMPETÊNCIAS, HABILIDADES, FORMAÇÃO, CURSOS, IDIOMAS) | A seção vira lista vazia e some da tela, sem erro.                                                                            | Ajustar `_isKnownSection` e `_normalizeSectionKey` no parser                        |
| Adicionar um `##` antes de RESUMO                                                                                                    | Se não for palavra-chave de seção, vira o cargo do topo (headline).                                                           | Evitar cabeçalhos extras antes das seções                                           |
| Mudar a categoria "Arquitetura" em COMPETÊNCIAS                                                                                      | O painel de perfil perde a stack principal e usa o texto fixo "Flutter • Riverpod • Clean Architecture".                      | Manter o nome ou ajustar `profile_panel.dart`                                       |
| Mudar categorias com "gest" ou "metod"                                                                                               | Deixam de aparecer no bloco Gestão e Metodologias do painel de habilidades.                                                   | Manter os nomes ou ajustar `skills_panel.dart`                                      |
| Renomear o projeto "Anti-UX"                                                                                                         | O botão deixa de ser "Jogar" e vira "Abrir".                                                                                  | Ajustar `projectActionLabel` em `app_locale.dart`                                   |
| Trocar a URL de um projeto                                                                                                           | Botão vira "GitHub" se contiver `github.com` e "Visitar" se contiver `vercel.app`.                                            | Nenhum, se o padrão for mantido                                                     |
| Alterar a linha de contato (localização \| telefone \| e-mail)                                                                       | O e-mail só é lido se a linha tiver `\|` e `@`. Os links são detectados pelo prefixo do rótulo (LinkedIn, GitHub, Portfólio). | Manter o formato                                                                    |
| Alterar a linha "Disponível..."                                                                                                      | Muda o badge de disponibilidade.                                                                                              | Atualizar `cv_en.json`                                                              |
| Mudar a quantidade de itens (experiências, projetos, skills, etc.)                                                                   | `test/features/portfolio/data/cv_markdown_parser_test.dart` falha.                                                            | Atualizar os números e strings esperados no teste                                   |

## Cuidados com `assets/cv_en.json`

- É um mapa literal PT → EN. A chave precisa ser idêntica ao texto gerado pelo parser: mesma pontuação, mesmos espaços e o mesmo travessão em datas (por exemplo, `06/2026 – atual`).
- O parser junta linhas de um mesmo parágrafo com espaço e remove `**`. A chave deve usar esse texto final, não o Markdown original.
- Não há validação de chaves faltantes. Para conferir, troque o idioma para EN e procure trechos ainda em português.
- Adicionar um novo arquivo de tradução exige registrá-lo em `pubspec.yaml`, em `assets`.

## Cuidados com a localização da interface (ARB)

- `app_pt.arb` é o modelo (`l10n.yaml`). Toda chave nova deve existir também em `app_en.arb`.
- Depois de alterar ARBs, rode `flutter gen-l10n`. Os arquivos em `lib/l10n/generated/` são versionados e não devem ser editados à mão.
- Chave nova em ARB também exige getter em `HudStrings` (`lib/core/localization/app_locale.dart`).
- Não escreva texto fixo em widgets. Use `HudStrings`, exceto para textos que já existem hardcoded e são deliberadamente fixos (como "GitHub").

## Dependências entre código

| Arquivo                          | Depende de                                                                                      | Quem depende dele                                                                                                                              | Cuidado                                                                                                              |
| -------------------------------- | ----------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `main.dart`                      | `app.dart`, `cv_en_translations.dart`, `portfolio_providers.dart`, `preferences_providers.dart` | Ponto de entrada                                                                                                                               | Sobrescreve `sharedPreferencesProvider` e `cvEnTranslationsProvider`. Sem o override, a versão EN não tem traduções. |
| `portfolio_providers.dart`       | `AssetCvRepository`, `CvRepository`, `CvProfile`                                                | Shell, painéis, testes                                                                                                                         | `cvRepositoryProvider` é a troca natural para mocks em teste.                                                        |
| `HudStrings` (`app_locale.dart`) | Localizações geradas, mapa `cv_en`                                                              | `desktop_hud_shell`, `mobile_section_page`, `mobile_start_hub`, `profile_panel`, `quests_panel`, `projects_panel`, `skills_panel`, `hud_cards` | Mudar a assinatura do construtor exige atualizar todos esses arquivos.                                               |
| `CvProfile` (`cv_profile.dart`)  | Nada                                                                                            | Parser, painéis, cards e `portfolio_shell_widget_test.dart`                                                                                    | Adicionar ou renomear campo exige atualizar o parser e o perfil de exemplo nos testes.                               |
| `CvMarkdownParser`               | Entidades de domínio                                                                            | `AssetCvRepository` e testes                                                                                                                   | Depende da forma exata do Markdown (ver tabela acima).                                                               |
| `hud_tokens.dart`                | Nada                                                                                            | Shell, desktop, mobile e temas                                                                                                                 | Breakpoints ali decidem entre layout mobile e desktop.                                                               |
| `pubspec.yaml`                   | Pastas e arquivos em `assets`                                                                   | Build                                                                                                                                          | Arquivos fora das pastas listadas (como `cv.md` e `cv_en.json`) não entram no build.                                 |

## Cuidados com build e publicação

- Todo push em `main` roda `flutter analyze` e `flutter test` e depois publica no GitHub Pages. Uma alteração de `cv.md` com teste quebrado bloqueia o deploy.
- O build usa `--base-href /portfolio/`. Use caminhos relativos para assets (`assets/...`), nunca `/assets/...`.
- `web/index.html` tem meta tags com a URL de produção de `assets/home/caio_portrait.jpg`. Se trocar a foto, atualize essas tags.
- `build/`, `.dart_tool/` e `.venv/` são gerados. Não os edite.
- `design/*.html` são protótipos de referência e não entram no build.

## Checklist antes de commitar

1. `flutter pub get` se o `pubspec.yaml` mudou.
2. `flutter gen-l10n` se algum ARB mudou.
3. Conferir o texto EN em `cv_en.json` para cada texto alterado em `cv.md`.
4. `flutter analyze` sem erros.
5. `flutter test` sem falhas. Se o `cv.md` mudou, atualizar `cv_markdown_parser_test.dart`.
6. Testar a troca de idioma PT/EN e os layouts mobile e desktop.
