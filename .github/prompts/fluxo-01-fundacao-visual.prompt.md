---
name: "Fluxo 01 — Fundação visual Flutter"
description: "Criar a base visual Flutter do redesign Fluxo Digital, tokens escuros/violetas e marca Kainato sem refazer ainda as telas."
argument-hint: "Opcional: observações sobre a logomarca ou prioridade de plataforma"
agent: "agent"
---

# Fundação visual do redesign

Leia primeiro [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md), [README](../../README.md) e [cuidados e dependências](../../CUIDADOS_E_DEPENDENCIAS.md). Inspecione o estado atual dos arquivos antes de editar.

Implemente somente a fundação visual do redesign Flutter:

1. Evolua `HudColorScheme`, `HudTokens`, `HudTypography` e `HudTheme` para refletir o fundo editorial quase preto, textos claros/cinzas, linhas discretas e violeta da nova marca descritos na especificação. Mantenha claro/escuro, localização, contraste e consistência com os componentes existentes.
2. Crie um widget reutilizável de marca, por exemplo `KainatoBrandMark`, em `lib/core/` ou no local já adotado pelo projeto. A marca fornecida pelo usuário é a fonte de verdade: K geométrico branco luminoso, moldura quadrada de quatro cantos abertos e triângulo pequeno central inferior, sobre violeta profundo. Se a imagem de origem estiver disponível no workspace, use-a; caso contrário, construa uma versão vetorial com `CustomPainter` baseada nessa descrição, sem substituir por ícone/letra genérica. Torne escala e brilho configuráveis e forneça semântica acessível.
3. Aproveite fontes já registradas no projeto; não adicione dependências nem fontes remotas sem justificativa.
4. Não recrie ainda home, projetos ou serviços. Não remova widgets, providers, tradução, tema claro, preferências ou testes atuais. Preserve compatibilidade das APIs usadas pelos consumidores existentes.
5. Não introduza cookies, analytics, pixels, mapas de calor, formulários ou coleta de dados nessa etapa. Não adicione checkbox global de termos nem banner de cookies sem uma funcionalidade que torne isso aplicável. Preserve links e acesso às páginas legais existentes.

Antes de concluir, rode/avalie `flutter analyze` e os testes relevantes. Ajuste somente problemas causados pela fundação visual e informe os arquivos alterados, verificações executadas e decisões que dependem de uma imagem de logo local.
