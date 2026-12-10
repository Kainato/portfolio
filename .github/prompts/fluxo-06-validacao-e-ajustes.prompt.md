---
name: "Fluxo 06 — Validação final do redesign"
description: "Auditar o redesign Flutter Fluxo Digital em acessibilidade, responsividade, localização, testes e build Web/GitHub Pages."
argument-hint: "Opcional: informar viewport ou regressão já observada"
agent: "agent"
---

# Validação final

Leia [a especificação de aceite](../../docs/fluxo-digital-redesign-spec.md), o [escopo legal e de privacidade](../../docs/fluxo-digital-legal-scope.md), os [security guardrails](../../docs/fluxo-digital-security-scope.md), [cuidados e dependências](../../CUIDADOS_E_DEPENDENCIAS.md) e [README](../../README.md). Audite o estado real do código; não presuma que as etapas anteriores estão completas.

Faça uma validação final do portfólio Flutter redesenhado, corrigindo somente falhas relacionadas ao redesign:

1. Rode `flutter gen-l10n` se ARBs mudaram, `flutter analyze`, `flutter test` e build Web de produção com `--base-href /portfolio/`.
2. Verifique que a página Flutter contém Início, Projetos e Serviços; que marca/contato/links são reais; que as imagens locais carregam; e que idioma, tema, preferências, links externos, legal e parser do CV continuam funcionais.
3. Confira visualmente larguras estreitas (320–390 px), tablet e desktop; procure overflow, texto ilegível, controles encobertos, foco perdido, alvos pequenos e imagens esticadas. Teste teclado/leitor de tela nos controles essenciais e movimento reduzido.
4. Teste mudança de seção, seleção de serviço, anterior/próximo/pontos, zoom/modal e fallback da esfera sem WebGL/sem animação. Confirme que não há erros de console no app Web.
5. Confirme que `web/paginas/pagina-fluxo-digital-codigo-criativo/` permanece intacta como referência estática e que o build respeita o base-href do GitHub Pages.
6. Percorra os 24 itens do escopo legal: classifique cada um como aplicável, condicional ou não aplicável com evidência. Confira a consistência entre política/termos Markdown, `LegalDocuments` PT/EN, dados coletados de fato, armazenamento, cookies, scripts/requisições externas, fornecedores, licenças, autorizações de marcas e acessibilidade. Não adicione features de coleta/venda para satisfazer itens condicionais nem afirme conformidade jurídica garantida.
7. Percorra os cinco security guardrails e classifique aplicabilidade com evidência: autorização server-side em superfícies administrativas/API/mutações; política de senhas se houver auth; validação, escaping e sanitização de rich text se houver entrada dinâmica; erros genéricos no cliente e logs restritos no servidor; auditoria de versões e advisories de dependências com ferramentas compatíveis. Não crie backend, auth ou armazenamento de senha num portfólio estático. Não confunda `outdated` com scanner de vulnerabilidades e registre ferramentas/limitações reais.

Não adicione pacotes para mascarar problemas, não regenere/edite código manualmente fora do fluxo correto e não faça refatorações não relacionadas. Se alguma validação não puder ser executada, relate claramente o bloqueio em vez de declarar sucesso. Ao final, liste verificações, resultado e riscos restantes.
