# Security guardrails — redesign Flutter

> Escopo de engenharia defensiva para orientar prompts e revisão de código. Não é uma certificação de segurança. Aplique controles proporcionais ao que existe; não crie backend, login, APIs ou coleta de dados apenas para preencher este checklist.

## Contexto atual verificado

O projeto é um portfólio Flutter Web publicado como site estático no GitHub Pages. A arquitetura/documentação disponível não indica backend próprio, endpoints de API, Server Actions, painel administrativo, autenticação de usuários, senha de conta ou conteúdo HTML enviado por visitantes. O CV e os textos são conteúdo local do projeto; preferências são armazenadas no dispositivo.

Reavalie este contexto antes de cada mudança. A presença futura de serviços externos, um backend, formulários, conteúdo editável ou uma área administrativa muda a aplicabilidade.

## Guardrails obrigatórios

### 1. Autorização no servidor

- **Atual:** Não há superfície administrativa ou servidor de API identificado; classificar como não aplicável, com evidência, e não criar um backend de demonstração.
- **Se introduzida:** Toda página administrativa, endpoint, Server Action e mutação deve autenticar e autorizar no servidor antes de executar a lógica ou acessar/alterar dados. Aplicar menor privilégio e RBAC/`admin` quando houver papéis. Proteção ou ocultação de botões no Flutter/front-end nunca substitui autorização server-side. Testar chamadas diretas sem sessão, usuário sem papel e usuário autorizado.

### 2. Senhas

- **Atual:** O portfólio não tem login ou senha; não armazenar credenciais.
- **Se introduzido login:** Preferir provedor de autenticação gerenciado pela stack. Caso a aplicação controle senhas, usar Argon2id ou bcrypt com salt e parâmetros adequados à biblioteca atual. Nunca texto puro, MD5, SHA-1/SHA-256 simples ou criptografia reversível para armazenar senhas. Segredos devem permanecer no servidor/secret manager, nunca no bundle Flutter/Web.

### 3. Validação de entrada e XSS

- Validar e tipificar dados no limite confiável do backend antes de persistir ou executar ações; validação de interface é apenas conveniência.
- Para a UI Flutter, exibir texto por widgets de texto e evitar interpretar entrada como markup/HTML. Validar URLs e esquemas antes de abrir links externos.
- Não injetar HTML arbitrário. Se uma funcionalidade realmente exigir rich text controlado por usuário em uma superfície Web, usar sanitizador mantido e configurado por allowlist (por exemplo, DOMPurify no DOM, ou equivalente adequado à stack) além de escaping contextual; não confiar em regex ou no sanitizador apenas no cliente.
- O conteúdo atual de CV/Markdown é mantido pelo projeto. Não introduzir renderização HTML dinâmica nem dependência de sanitização sem necessidade real.

### 4. Erros e logs

- Na UI/API, retornar mensagens genéricas, úteis e sem dados sensíveis. Nunca expor stack traces, SQL, mensagens de banco, caminhos internos, tokens, secrets ou detalhes de infraestrutura.
- Se houver servidor, registrar detalhes técnicos somente em logs de servidor com acesso restrito, redigindo segredos e dados pessoais. Não registrar tokens, senhas ou conteúdo sensível.
- No Flutter, tratar estados de falha com mensagem amigável; detalhes de debug somente em ambiente de desenvolvimento, sem vazar em produção. Não afirmar existir logging server-side quando não há backend.

### 5. Dependências e vulnerabilidades

- Antes de setup/deploy que altere a cadeia de build ou de atualizar/instalar/remover pacotes, revisar versões e avisos conhecidos do ecossistema e do arquivo lock. Em Dart/Flutter, usar `flutter pub outdated` para versões e ferramentas de advisories compatíveis com o ambiente; verificar alertas do GitHub/Dependabot quando disponíveis. `outdated` sozinho não é prova de ausência de CVEs.
- Não executar `npm audit` em dependências Dart nem afirmar que uma varredura passou sem executá-la. Não usar comando de auditoria que não seja suportado pelo SDK/ferramenta instalada; registre a limitação e proponha uma alternativa aprovada (por exemplo, alertas do GitHub ou scanner OSV disponível na organização).
- Atualizar apenas pacotes necessários, ler changelogs/advisories e testar compatibilidade. Não fazer upgrade massivo automaticamente; explicar vulnerabilidades sem correção disponível e mitigação.

## Critérios de revisão

1. Classificar cada guardrail como **Aplicável**, **Condicional** ou **Não aplicável**, apresentando evidência observada no código e configuração.
2. Não criar autenticação, armazenador de senhas, serviço de API, logs remotos ou coleta de dados sem requisito explícito do proprietário.
3. Se a alteração adicionar uma nova superfície de servidor/dados, interromper a implementação insegura: desenhar autorização, validação, armazenamento, mensagens de erro, logs e testes antes de codificar a mutação.
4. Executar os testes de análise/autorização apropriados à stack existente. No Flutter atual, verificar que textos e erros não expõem dados internos, que não há renderização de HTML não sanitizado e que alterações de dependência foram auditadas no nível disponível.
5. Relatar limitações do ambiente de auditoria. “Nenhuma vulnerabilidade encontrada” só pode ser dito para ferramentas e arquivos efetivamente verificados.
