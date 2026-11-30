# Portfólio | Caio “Kainato” Calado

Portfólio pessoal em Flutter Web com experiência, projetos, formulário de contato por e-mail e compartilhamento por QR code. O site está publicado em [kainato.github.io/portfolio](https://kainato.github.io/portfolio).

## 🎯 Sobre o Projeto

Este repositório contém o código-fonte da página profissional de Caio Calado de Araújo. A interface adapta-se a celulares e desktops, oferece temas claro e escuro e pode ser usada em português ou inglês.

## ✨ Principais Funcionalidades

* 👨‍💻 **Abas de perfil:** Experiências, projetos, sobre e stack, com conteúdo que acompanha a altura da aba selecionada.
* ✉️ **Contato:** Formulário validado que prepara uma mensagem `mailto` sem backend.
* 🎨 **Tema e idioma:** Alternância entre temas claro/escuro e português/inglês.
* 🔗 **Compartilhamento:** Links para redes sociais, cópia de URL e QR code.

## 🏛️ Arquitetura

O código é separado por responsabilidade nas pastas `app/`, `core/` e `widgets/`:

```text
lib/
├── app/
│   └── home/sections/ # Cabeçalho, formulário, abas e seções de perfil
├── core/
│   ├── data/           # portfolio_data.dart e contact_link.dart
│   ├── models/         # Profile, Experience, Education, Language e projetos
│   ├── localization/   # Traduções e preferência de idioma
│   ├── theme/          # Temas e preferência claro/escuro
│   └── utils/          # Abertura de links e mailto
└── widgets/base/       # ProfileCard e animação ScrollReveal
```

Os dados editáveis do perfil ficam em `lib/core/data/portfolio_data.dart`; os links de contato estão em `lib/core/data/contact_link.dart`. O currículo PDF está em `assets/home/curriculo_caio_calado.pdf`.

## 🛠️ Stack Tecnológico

 * Framework: Flutter (Dart)
 * Web: Flutter Web e GitHub Pages
 * Utilitários: `url_launcher`, `font_awesome_flutter` e `qr_flutter`

## Build e publicação

```sh
flutter pub get
flutter analyze
flutter build web --base-href /portfolio/
```

Copie o conteúdo de `build/web/` para `docs/` para atualizar a versão publicada pelo GitHub Pages.

## 📬 Contato

 * GitHub: [@Kainato](https://github.com/Kainato)
 * LinkedIn: [Caio Kainato Calado](https://www.linkedin.com/in/kainato)
 * E-mail: [caiocaladaraujo@gmail.com](mailto:caiocaladaraujo@gmail.com)
