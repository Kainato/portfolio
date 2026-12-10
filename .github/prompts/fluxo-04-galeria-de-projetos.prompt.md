---
name: "Fluxo 04 — Galeria de projetos"
description: "Implementar em Flutter a galeria de estudos visuais, com imagens originais, navegação, zoom e modal responsivo."
argument-hint: "Opcional: indicar projeto ou interação prioritária"
agent: "agent"
---

# Galeria de projetos

Leia [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md) e a seção Projetos da [página HTML](../../web/paginas/pagina-fluxo-digital-codigo-criativo/index.html). Inspecione primeiro os modelos e painéis de projetos existentes para preservar dados e links do portfólio atual.

Implemente a tela Projetos Flutter com a hierarquia da referência:

- Rótulo de seção; descrição e lista de direção visual; imagem principal ampla, miniaturas geral/detalhe, legenda; controles anterior/próximo e pontos de seleção.
- Modal acessível para explorar a imagem, com zoom/arraste quando suportado, fechamento por botão/escape e foco controlado. Em touch, permitir uso sem depender do hover; respeitar redução de movimento.
- Desktop em duas colunas (texto aproximadamente 36%, galeria restante, proporção da imagem perto de 1.65:1). Mobile mostra imagem antes do texto, sem overflow horizontal.
- Inclua os estudos Casa Pátio, Corrente Azul, Relevo Vivo e Orvalho Óptico com suas imagens originais disponíveis em `web/paginas/pagina-fluxo-digital-codigo-criativo/`. Não invente substitutos. Copie os arquivos para uma pasta de assets Flutter coerente, registre-a no `pubspec.yaml` e utilize `Image.asset`/carregamento local robusto, mantendo a página HTML e seus arquivos intactos.
- Antes de publicar imagens, fontes, ícones ou código de terceiros, confirme licença, atribuição e autorização de uso. Não exponha logotipos de clientes sem autorização formal; se a permissão não estiver comprovada, não os adicione.
- Preserve os projetos verdadeiros já existentes no CV e seus links; não troque dados de produção por textos ou URLs de exemplo. Organize a origem dos estudos visuais para não misturar conteúdo demonstrativo com o inventário profissional.
- Estados vazios e falha de imagem devem ser tratados visualmente sem quebrar a tela.

Integre com o shell/navegação existentes. Não altere a home ou os serviços. Rode `flutter pub get` se necessário, `flutter analyze` e testes relevantes; confira primeiro, meio e último item e a abertura/fechamento do modal.
