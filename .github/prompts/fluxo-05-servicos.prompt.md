---
name: "Fluxo 05 — Serviços interativos"
description: "Criar a seção Flutter de serviços com duas categorias, chips selecionáveis e descrição acessível."
argument-hint: "Opcional: informar serviços comerciais atuais que devam substituir os exemplos"
agent: "agent"
---

# Serviços interativos

Consulte [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md) e a seção Serviços da [página HTML](../../web/paginas/pagina-fluxo-digital-codigo-criativo/index.html). Inspecione a navegação, tokens e convenções de localização já implementados.

Implemente a seção Serviços em Flutter, sem alterar a home, a galeria ou o shell:

- Duas categorias visuais: “Design e direção de arte” e “Desenvolvimento criativo”.
- Chips selecionáveis para Design de sites, Interfaces, Cenas 3D, Protótipos, Sites interativos, Shaders WebGL, Animação, Integração de conteúdo e Otimização.
- Ao selecionar um chip, destacar o estado ativo e apresentar a descrição correspondente numa área `live region`/semântica apropriada, mantendo comportamento de teclado e toque.
- Usar fundo escuro, linha fina e acentos violeta/lavanda da nova logomarca; no desktop alinhar a composição para a direita e no mobile evitar que o conteúdo fique escondido atrás da esfera.
- Levar cada rótulo e descrição para PT/EN nos ARBs; rodar `flutter gen-l10n` e nunca editar os arquivos gerados manualmente. Adaptar textos comerciais à realidade do projeto quando houver conteúdo canônico; não prometer serviços que não foram confirmados.
- Não adicionar checkout, assinatura, urgência artificial, contador regressivo, depoimento ou nota sem evidência. Descrições e resultados devem ser verificáveis e não podem sugerir garantias que o responsável não confirmou.
- Estado inicial com instrução curta para escolher um serviço; transições discretas e compatíveis com redução de movimento.

Rode `flutter analyze` e testes relacionados. Verifique seleção, alternância de idioma e layout estreito.
