# Design QA — Portfólio Kainato

## Referência
- Captura enviada pelo usuário: `C:\Users\Caio\Pictures\Screenshots\Captura de tela 2026-11-30 094253.png` (1059 × 977 px).
- Implementação: prévia local em `http://127.0.0.1:4174/`.

## Revisão visual
- Prévia avaliada no navegador integrado do Codex em viewport aproximado de 682 × 713 px, tema escuro; a referência mostra tema claro e largura maior.
- A página apresenta cabeçalho de perfil com retrato, função, localização e disponibilidade; ações de contato e currículo; formulário; abas de conteúdo; e seções de formação, habilidades, idiomas e compartilhamento.
- No tamanho estreito, perfil e ações se reorganizam em coluna e os campos do formulário se adaptam à largura. Não observei overflow horizontal no trecho visível.
- A comparação visual é estrutural, não pixel a pixel: não foi possível igualar as dimensões da captura original no viewport disponível. A alternância de tema foi conferida separadamente.

## Interações verificadas
- Atalho “Falar comigo” leva ao formulário.
- Validação impede envio vazio e identifica nome, e-mail e mensagem obrigatórios.
- Abas de projetos e stack trocam o conteúdo.
- Compartilhamento exibe canais e QR code; copiar link fecha a folha e confirma a cópia.
- Seções inferiores e rodapé aparecem ao rolar a página.

## Iterações
- Ajustados tamanhos dos botões de contato para evitar quebra de texto em viewport estreito.
- Corrigida confirmação de “Copiar link” para aparecer após fechar a folha de compartilhamento.

## Resultado
PASS — fluxos e apresentação responsiva verificados na prévia. A limitação da comparação de viewport está registrada acima.
