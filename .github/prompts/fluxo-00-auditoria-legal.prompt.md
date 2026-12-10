---
name: "Fluxo 00 — Auditoria legal e privacidade"
description: "Auditar o redesign e o portfólio Flutter conforme o checklist LGPD/CDC, separando obrigações reais de itens condicionais sem inventar coleta ou vendas."
argument-hint: "Opcional: informar nova funcionalidade comercial, formulário ou serviço de terceiros a avaliar"
agent: "agent"
---

# Auditoria legal e de privacidade

Leia primeiro [o escopo legal e de privacidade](../../docs/fluxo-digital-legal-scope.md), [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md), [a política de privacidade](../../POLITICA_DE_PRIVACIDADE.md), [os termos de uso](../../TERMOS_DE_USO.md), o espelho em Flutter `lib/features/legal/legal_documents.dart` e [cuidados e dependências](../../CUIDADOS_E_DEPENDENCIAS.md). Inspecione o código atual, inclusive os recursos Web, fontes/CDNs, armazenamento, chamadas externas, links, dependências e o comportamento publicado.

Faça uma auditoria factual baseada nos 24 itens do checklist. Para cada item, informe: **Aplicável**, **Condicional** ou **Não aplicável**; evidência no código/documentação; lacuna; ação proporcional. Considere que o produto atual é um portfólio informativo sem cadastro, formulário, checkout, assinatura, campanha de e-mail ou rastreador próprio, salvo se a inspeção provar que isso mudou.

Regras obrigatórias:

- Não implemente features de captura de dados, aceite global, banner de cookies, marketing, conta, checkout, cancelamento ou painel de dados quando o fluxo correspondente não existir. Não invente CNPJ, endereço, DPO, contratos assinados, prazos, estatísticas, depoimentos, consentimentos ou promessas comerciais.
- Diferencie armazenamento local necessário, logs do provedor, requisições a fontes/CDNs e rastreamento opcional. Bloqueie scripts não essenciais antes do consentimento aplicável se algum rastreador for introduzido; não declare que uma fonte remota é analytics sem evidência.
- Confirme referências, escopo e prazos em fontes oficiais vigentes antes de alterar textos legais. Dê atenção especial ao critério e prazo de notificação de incidentes da Resolução CD/ANPD 15/2024: só descreva obrigação quando o incidente e os critérios legais forem aplicáveis; nunca alegue notificação automática pelo app sem implementação.
- Se houver lacuna factual na política/termos, proponha a menor correção necessária. Mantenha `POLITICA_DE_PRIVACIDADE.md`, `TERMOS_DE_USO.md` e `LegalDocuments` PT/EN sincronizados; atualize testes relacionados. Não altere a data de revisão sem registrar uma mudança efetiva.
- Verifique licenças de imagens, mídia, fontes, ícones e dependências, autorização formal para logos de clientes, acessibilidade e fornecedores/operadores reais. Pendências que dependem do proprietário devem ser registradas como perguntas, não preenchidas por suposição.
- A orientação não substitui consultoria jurídica. Não declarar “100% em conformidade” nem apresentar este checklist como parecer.

Comece apresentando a matriz curta de aplicabilidade e as lacunas que encontrou. Implemente somente correções documentais ou de UX claramente sustentadas pelos fatos e pelo escopo aprovado; para decisão jurídica, dado empresarial ausente ou nova funcionalidade, pare nesse ponto e deixe a pergunta objetiva ao proprietário. Ao final, liste arquivos alterados, verificações/testes e itens ainda pendentes de validação jurídica.
