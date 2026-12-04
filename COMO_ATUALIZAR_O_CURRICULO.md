# Como atualizar o currículo do portfólio

Este guia explica, passo a passo, como mudar o conteúdo do currículo sem quebrar o site.

## Antes de começar

Você vai mexer em 2 arquivos principais:

1. `assets/cv.md`: o currículo em português. É dele que o site lê tudo.
2. `assets/cv_en.json`: a tradução para inglês. Cada texto em português precisa de uma linha aqui.

Também pode ser preciso mexer em um teste, mas só se você mudar a quantidade de itens (veja o passo 5).

## Passo 1: editar o currículo em português

Abra `assets/cv.md` e faça as mudanças de texto que quiser.

Regras para não quebrar nada:

- Não apague nem renomeie os títulos de seção que começam com `##`. As seções são: RESUMO, EXPERIÊNCIA, PROJETOS, COMPETÊNCIAS, HABILIDADES, FORMAÇÃO, CURSOS e IDIOMAS. Se você apagar ou renomear uma, ela some do site, sem aviso de erro.
- Não crie novos títulos `##` antes de RESUMO. Eles viram o cargo que aparece no topo.
- Mantenha o formato da linha de contato: `localização | telefone | e-mail`. O e-mail só é reconhecido se a linha tiver o caractere `|` e o caractere `@`.
- Se mudar o nome da categoria "Arquitetura" em COMPETÊNCIAS, o painel de perfil perde a stack principal.
- Categorias com as palavras "gest" ou "metod" aparecem no bloco de Gestão e Metodologias. Se mudar o nome, elas podem sumir desse bloco.
- Se mudar a URL de um projeto, o botão muda de nome: "GitHub" se o link tiver github.com, "Visitar" se tiver vercel.app.
- Cuidado com as métricas. O site procura as palavras "anos", "mil downloads", "unidades" e "perfis" no resumo e nas experiências. Se você remover essas palavras, o site mostra valores fixos antigos, sem erro.

## Passo 2: atualizar a tradução em inglês

Abra `assets/cv_en.json`. Ele é uma lista de pares no formato:

```json
"Texto em português": "English text",
```

Para cada texto que você mudou no `cv.md`:

1. Procure o texto antigo no arquivo `cv_en.json`.
2. Troque o texto da chave (a parte da esquerda) pelo texto novo em português.
3. Troque o valor (a parte da direita) pela tradução em inglês.

Atenção:

- A chave precisa ser exatamente igual ao texto que aparece no site. Copie do site, não do Markdown. Não coloque `**` nem outros símbolos de Markdown.
- Mantenha a mesma pontuação e o mesmo travessão nas datas. Por exemplo: `06/2026 – atual` usa o travessão `–`, não um hífen `-`.
- Não apague a vírgula entre as linhas, e não deixe vírgula sobrando na última linha. Um erro de vírgula quebra o arquivo inteiro.
- O sistema não avisa se uma chave estiver faltando. Por isso, confira no passo 4.

## Passo 3: rodar os testes

Abra o terminal na pasta do projeto (`kainato_portfolio`) e rode:

```text
flutter analyze
flutter test
```

- `flutter analyze` deve terminar sem erros.
- `flutter test` deve terminar sem falhas.

Se um teste falhar, leia a mensagem. Ela costuma dizer qual valor era esperado e qual foi encontrado.

## Passo 4: conferir no site

1. Rode o site localmente com `flutter run -d chrome`.
2. Confira a versão em português. Veja se o texto novo aparece.
3. Troque o idioma para inglês pelo botão de idioma da interface.
4. Procure trechos que ainda estão em português. Se achar, a chave correspondente está faltando ou diferente em `cv_en.json`. Volte ao passo 2.
5. Teste nos dois layouts: uma janela estreita (celular) e uma janela larga (desktop).

## Passo 5: teste do parser (só se mudou quantidade de itens)

Se você adicionou ou removeu experiências, projetos, skills ou outros itens, o arquivo `test/features/portfolio/data/cv_markdown_parser_test.dart` vai falhar. Abra esse arquivo, atualize os números e os textos esperados, e rode `flutter test` de novo.

## Passo 6: se você mudou o ano de experiência

O arquivo `web/index.html` repete "6+ anos de experiência" nas meta tags. Se esse número mudar, atualize também ali.

## Passo 7: publicar

Quando tudo estiver certo:

1. Salve os arquivos.
2. Faça o commit e o push para a branch `main`.

O site é publicado sozinho no GitHub Pages. Se os testes quebrarem, a publicação é bloqueada. Por isso, o passo 3 é importante.

## Não precisa fazer

- Não é preciso rodar `flutter gen-l10n`. Ele só é necessário quando você mexe nos arquivos de tradução da interface (ARB), o que não acontece ao atualizar o currículo.
- Não é preciso mexer no `pubspec.yaml`.
- Não edite nada dentro das pastas `build/` e `lib/l10n/generated/`. Elas são geradas automaticamente.

## Checklist rápido

- [ ] Editei `assets/cv.md` sem apagar títulos `##`.
- [ ] Atualizei cada texto alterado em `assets/cv_en.json`, sem erro de vírgula.
- [ ] `flutter analyze` sem erros.
- [ ] `flutter test` sem falhas.
- [ ] Conferi PT e EN no site.
- [ ] Conferi o layout mobile e desktop.
- [ ] Atualizei `web/index.html`, se mudei os anos de experiência.
- [ ] Fiz commit e push.
