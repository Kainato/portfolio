---
name: "Fluxo 03 — Início e esfera reativa"
description: "Implementar a abertura Flutter editorial com título, biografia, CTA e esfera iridescente reativa inspirada na página HTML."
argument-hint: "Opcional: ajustes de comportamento ou intensidade da animação"
agent: "agent"
---

# Início e esfera reativa

Use [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md) e a página [HTML de referência](../../web/paginas/pagina-fluxo-digital-codigo-criativo/index.html). Inspecione o perfil/CV e os widgets da home para manter dados reais e localização existentes.

Implemente a tela Início em Flutter, integrada ao shell já redesenhado:

- Reproduza a composição editorial do HTML: título forte “Código Criativo”, palavra “Código” com tratamento itálico/serifado aproximado pelas fontes locais disponíveis, resumo real do perfil, CTA para Projetos e espaços negativos. Use nome, contato, disponibilidade e links verdadeiros do projeto; não copie `Caio Luz` ou `oi@fluxodigital.example` do conteúdo demonstrativo.
- Crie a esfera iridescente reativa ao ponteiro/toque sem WebView. Use Flutter (`CustomPainter`, gradientes, animações ou shader Flutter quando suportado); não introduza Three.js, JavaScript externo ou dependências apenas para imitar o WebGL.
- Não carregue fontes remotas ou scripts de terceiros por conveniência. Não introduza rastreadores/cookies; se uma integração externa for realmente necessária, explique os dados/requisições envolvidos e sinalize para auditoria legal antes de habilitá-la.
- A esfera deve reagir suavemente, ter fallback estático, adaptar tamanho/posição para desktop e celular, limitar trabalho por frame e pausar quando a tela não está visível. Respeite a configuração do sistema para reduzir animações.
- Garanta que texto, botões e navegação fiquem à frente da cena e legíveis; o canvas/pintura não pode interceptar gestos destinados aos controles.
- O CTA navega para Projetos pelo fluxo já implementado; o widget de hora usa fuso de Brasília e atualiza sem rebuilds excessivos.

Mantenha a implementação separada em widgets/painéis apropriados à arquitetura por features. Não refaça Projetos ou Serviços nesta etapa. Rode `flutter analyze`, testes relevantes e verifique renderização em largura desktop e mobile.
