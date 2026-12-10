# Especificação de redesign — Fluxo Digital + marca Kainato

## Objetivo

Redesenhar a interface Flutter do portfólio para reproduzir o fluxo, a composição e as interações da página de referência, com a identidade visual da nova logomarca. A implementação final deve ser Flutter nativo, responsivo e integrado ao projeto atual. A página HTML permanece como referência visual/funcional, não deve ser embutida em WebView nem substituir o app Flutter.

## Fontes de verdade

- Referência de layout, conteúdo e interações: [página HTML](../web/paginas/pagina-fluxo-digital-codigo-criativo/index.html).
- Arquitetura e fluxos existentes: [README](../README.md), [cuidados e dependências](../CUIDADOS_E_DEPENDENCIAS.md), código em `lib/`, traduções em `lib/l10n/` e testes em `test/`.
- Marca: imagem da nova logomarca compartilhada pelo usuário. Ela mostra um campo quadrado violeta profundo, um “K” branco geométrico com brilho suave, quatro cantos/brackets brancos abertos e um pequeno triângulo central inferior. A imagem é a fonte de verdade; não substituir por ícone genérico, letra tipográfica ou marca inventada.

## Direção visual

- Manter o clima minimalista, escuro e editorial do HTML: fundo quase preto (`#000`), texto principal claro (`#F7F7F7`), texto secundário cinza (`#B5B5BC`), divisórias brancas com baixa opacidade e bastante espaço negativo.
- Trazer o violeta da marca para os detalhes, estados ativos, foco e iluminação: violeta profundo inspirado no fundo da logo (aproximação inicial `#24145F`), lavanda `#B4ACFF` e brilho branco. O violeta deve assinar a interface, não transformar todos os fundos em roxo.
- Preservar tipografia contida e hierarquia forte. O HTML usa Anton para títulos, Playfair Display itálico para “Código” e JetBrains Mono para a interface. No Flutter, priorizar as fontes já incluídas no projeto (Rajdhani, Inter e JetBrains Mono), aproximando a hierarquia sem buscar fontes em runtime. Não introduzir dependência de pacote sem necessidade comprovada.
- Componentes discretos: contornos finos, botões com cantos moderados, chips de serviço, animações suaves e foco acessível. Respeitar `prefers-reduced-motion`/preferência equivalente do sistema.

## Estrutura visual a preservar

1. **Abertura / Início** — cabeçalho com marca, disponibilidade/contato e navegação; título editorial em destaque; resumo real do perfil; CTA para projetos; rodapé com hora local, atalhos e assinatura. No desktop, composição horizontal arejada. No celular, empilhar conteúdo sem esconder CTA ou rodapé.
2. **Projetos** — rótulo de seção; descrição, direção visual e tópicos à esquerda; imagem grande à direita em proporção aproximada 1.65:1; miniaturas geral/detalhe, zoom, modal para explorar, paginação anterior/próximo e pontos de seleção. Em telas estreitas, imagem primeiro e texto em seguida.
3. **Serviços** — duas categorias (“Design e direção de arte” e “Desenvolvimento criativo”), chips selecionáveis e descrição dinâmica do serviço ativo; fundo/iluminação violeta em posição oposta à composição da abertura.
4. **Transições** — três destinos claros (Início, Projetos, Serviços), estado ativo evidente, conteúdo com entrada sutil e restauração previsível ao navegar.

## Referência de conteúdo dos projetos

Usar os quatro estudos e as imagens originais existentes na pasta da página HTML, sem substituí-las por imagens aleatórias: Casa Pátio (`patio.webp`), Corrente Azul (`corrente.webp`), Relevo Vivo (`relevo.webp`) e Orvalho Óptico (`orvalho.webp`). Na implementação Flutter, organizar as cópias em uma pasta de assets coerente e registrar os assets no `pubspec.yaml`; manter a página HTML e seus arquivos estáticos intactos.

A referência HTML usa “Caio Luz” e um e-mail `example` ilustrativo. No aplicativo, manter a identidade, o contato e o conteúdo verdadeiros já usados no currículo e no portfólio. Não introduzir e-mail, URLs ou dados fictícios.

## Esfera reativa

A abertura do HTML apresenta uma esfera iridescente em WebGL que reage ao cursor e muda de tratamento entre seções. Recriar essa sensação em Flutter sem WebView: preferir uma implementação eficiente com `CustomPainter`, animações e gradientes; usar shader Flutter somente se houver ganho real e suporte validado para os alvos do projeto. Oferecer fallback estático quando necessário, limitar custo em telas móveis e respeitar redução de movimento. A esfera e o brilho não podem comprometer leitura nem interação.

## Regras legais e privacidade

Use o [escopo legal e de privacidade](fluxo-digital-legal-scope.md) como checklist obrigatório para auditoria e decisões de implementação. Ele diferencia as 24 referências fornecidas pelo responsável entre obrigações aplicáveis, condicionais e não aplicáveis ao portfólio informativo atual. Não adicione cadastro, cookies, marketing, checkout ou coleta de dados apenas para satisfazer itens condicionais; confirme comportamento real, mantenha política e termos sincronizados e sinalize dúvidas que exigem decisão do proprietário/advogado. O checklist não é parecer jurídico nem garantia de conformidade.

## Regras obrigatórias de segurança

Use os [security guardrails](fluxo-digital-security-scope.md) e execute o prompt de auditoria de segurança antes das etapas visuais. Os cinco controles cobrem autorização no servidor para futuras APIs/mutações, armazenamento seguro de senhas se houver autenticação, validação/escaping contra XSS, erros genéricos no cliente e auditoria de dependências. O portfólio atual é estático e não deve ganhar backend, login ou coleta de dados apenas para tornar aplicáveis controles condicionais. Antes de setup/deploy que altere a cadeia de dependências ou de qualquer atualização de pacote, revisar advisories com ferramentas compatíveis; `outdated` sozinho não comprova ausência de vulnerabilidades.

## Restrições de implementação

- Preservar os dados e recursos atuais: currículo Markdown e parser, CV em PT/EN, troca de idioma, tema/preferências persistidas, links externos, documentos legais, navegação e testes.
- Manter a arquitetura orientada a features descrita no README; não recriar a aplicação inteira em um widget monolítico e não remover funcionalidades existentes para facilitar o redesign.
- Integrar o visual ao `HudTheme`, tokens, providers e páginas Flutter existentes. Reutilizar componentes onde fizer sentido e evitar duplicar lógica de negócio.
- Não editar arquivos gerados em `lib/l10n/generated/` manualmente. Novos textos de interface devem existir em PT e EN nos ARBs e ser gerados com `flutter gen-l10n`.
- Sem dependências novas por padrão. Se uma nova dependência for indispensável, explicar o motivo antes de adicioná-la e avaliar impacto em Web, desktop, mobile, CI e licença.
- Manter compatibilidade com publicação em GitHub Pages usando `--base-href /portfolio/`; assets Flutter devem usar referências compatíveis com o base-href.

## Critérios de aceite

- A aplicação Flutter, e não apenas a página HTML, segue o fluxo visual Início → Projetos → Serviços e a identidade violeta/branca da nova marca.
- Desktop e mobile têm composições próprias, sem overflow e sem controles inacessíveis.
- As imagens e textos reais carregam; galeria, zoom, seleção de serviço, navegação, idioma e preferências continuam funcionando.
- A marca é reconhecível e não foi substituída por um ícone genérico.
- `flutter analyze` e `flutter test` passam; validar também build Web com base-href `/portfolio/` e verificar manualmente os principais tamanhos de tela.
