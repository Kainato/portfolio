---
name: "Fluxo 02 — Shell e navegação"
description: "Reorganizar o shell Flutter para o fluxo visual Início, Projetos e Serviços, mantendo arquitetura, estado, idioma e preferências."
argument-hint: "Opcional: plataforma prioritária para navegação responsiva"
agent: "agent"
---

# Shell e navegação

Leia [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md) e confira a fundação já implementada no projeto. Inspecione `PortfolioShellPage`, shell desktop/mobile, providers de navegação/preferências e `KainatoPortfolioApp` antes de editar.

Implemente o shell e a navegação Flutter para corresponder ao cabeçalho, aos destinos e ao rodapé da página HTML de referência:

- Três destinos: Início, Projetos e Serviços, com estado atual visível e acionável por teclado/leitor de tela.
- Desktop: cabeçalho editorial arejado, marca à esquerda, informações de contato/disponibilidade e navegação; esconder os metadados quando o layout/referência pedir. Rodapé com hora local de Brasília, atalhos e assinatura.
- Mobile: cabeçalho compacto com marca e navegação acessível; ocultar metadados que não cabem sem perder contato/CTA; rodapé que não cobre conteúdo e funciona com altura variável.
- Manter acessíveis no rodapé/área legal os links para Política de Privacidade e Termos de Uso, sem ocultá-los em navegação inacessível; preservar as telas legais e seu conteúdo PT/EN.
- Usar o mecanismo de navegação e os providers existentes sempre que possível. Manter deep links/rotas Web que já existam e preservar estado de idioma, tema e seção conforme o comportamento atual. Não introduzir roteador ou dependência nova sem necessidade comprovada.
- Integrar o widget da marca e tokens criados na etapa anterior. Criar widgets compartilhados pequenos se isso reduzir duplicação, mantendo a arquitetura por features.
- Transições discretas, respeitando a redução de movimento e sem capturar foco indevidamente.

Não implemente o conteúdo detalhado da esfera, galeria ou chips de serviços nesta etapa. Não reescreva as telas legais nem elimine recursos antigos.

Valide desktop e celular, troca PT/EN, tema e navegação. Rode `flutter analyze` e os testes pertinentes; corrija regressões introduzidas.
