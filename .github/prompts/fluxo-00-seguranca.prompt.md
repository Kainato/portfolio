---
name: "Fluxo 00 — Auditoria de segurança"
description: "Revisar segurança do redesign Flutter: autorização server-side, credenciais, XSS, erros/logs e vulnerabilidades de dependências."
argument-hint: "Opcional: informar pacote, endpoint ou fluxo novo para revisar"
agent: "agent"
---

# Auditoria de segurança

Leia [os security guardrails](../../docs/fluxo-digital-security-scope.md), [a especificação do redesign](../../docs/fluxo-digital-redesign-spec.md), [cuidados e dependências](../../CUIDADOS_E_DEPENDENCIAS.md), `pubspec.yaml`, `pubspec.lock` e os arquivos relevantes do app. Verifique a arquitetura real antes de concluir que existe ou não um backend.

Faça auditoria defensiva dos cinco guardrails. Para cada um, informe **Aplicável**, **Condicional** ou **Não aplicável**, evidência encontrada, risco e ação proporcional:

1. Toda rota admin, endpoint/API, Server Action e mutação protege autenticação e autorização com RBAC no servidor antes de qualquer lógica ou acesso a dados; não basta esconder controles no frontend.
2. Não há senha em texto puro nem hash simples MD5/SHA. Se houver autenticação futura, prefira Auth gerenciado ou Argon2id/bcrypt com salt adequado; segredos nunca ficam no bundle Flutter/Web.
3. Entradas são validadas/tipificadas no backend quando existe; conteúdo dinâmico é exibido com escaping contextual. Não renderize HTML de usuário sem sanitização por allowlist (DOMPurify no DOM ou equivalente apropriado à stack), e valide URLs/esquemas.
4. Frontend/API não expõem stack traces, mensagens de banco, paths internos, tokens ou detalhes de infraestrutura. Erros de produção são genéricos; logs técnicos, se houver servidor, ficam restritos no servidor e sem segredos/dados pessoais.
5. Em setup/deploy que altere dependências e em atualizações de pacotes, revisar lockfile, versões e advisories conhecidos com ferramentas suportadas; `outdated` não equivale a uma auditoria de vulnerabilidades.

Para o portfólio atual, não crie backend, painel administrativo, autenticação, senha, rich text, serviço de log ou coleta de dados só para “cumprir” itens condicionais. Se não existir servidor, deixe explícito que autorização server-side não se aplica ao código atual e que qualquer futura API/mutação exige esse controle antes de entrar em produção.

Se houver alteração de dependências, use as ferramentas Dart/Flutter compatíveis com o ambiente (por exemplo, `flutter pub outdated` para versões e alertas de Dependabot/OSV quando disponíveis). Não use `npm audit` para pacotes Dart, não presuma que comando de auditoria existe e não declare uma varredura limpa sem executá-la. Se o ambiente não oferecer scanner de CVEs, registre essa limitação e não faça upgrades massivos sem justificar e testar.

Corrija apenas vulnerabilidades concretas dentro do escopo atual. Se um desenho exigir autenticação/autorização ou armazenamento seguro que não existe, proponha a arquitetura e pare antes de implementar uma versão insegura. Termine com matriz de evidências, arquivos alterados, verificações executadas e riscos/limitações restantes. Nunca declare o projeto “100% seguro”.
