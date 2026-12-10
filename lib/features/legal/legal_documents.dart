import 'package:kainato_portfolio/core/localization/app_locale.dart';

class LegalSection {
  const LegalSection({required this.heading, required this.paragraphs});

  final String heading;
  final List<String> paragraphs;
}

class LegalDocument {
  const LegalDocument({
    required this.title,
    required this.updatedLabel,
    required this.sections,
  });

  final String title;
  final String updatedLabel;
  final List<LegalSection> sections;
}

/// Texts mirror `POLITICA_DE_PRIVACIDADE.md` and `TERMOS_DE_USO.md`.
/// Update both places together.
class LegalDocuments {
  const LegalDocuments._();

  static const _privacyUpdated = '2026-12-10';
  static const _termsUpdated = '2026-12-03';

  static LegalDocument privacy(AppLocale locale) =>
      locale == AppLocale.en ? _privacyEn : _privacyPt;

  static LegalDocument terms(AppLocale locale) =>
      locale == AppLocale.en ? _termsEn : _termsPt;

  static const _privacyPt = LegalDocument(
    title: 'Política de Privacidade',
    updatedLabel: 'Última atualização: $_privacyUpdated',
    sections: [
      LegalSection(
        heading: '1. Quem mantém o site',
        paragraphs: [
          'Este site é mantido por Caio Calado de Araújo, Jaboatão dos Guararapes (PE). Dúvidas sobre esta política podem ser enviadas para caiocaladaraujo@gmail.com.',
        ],
      ),
      LegalSection(
        heading: '2. Dados coletados',
        paragraphs: [
          'O site não tem formulários, cadastro, login ou compra. Não coletamos nome, e-mail, telefone ou outros dados pessoais de quem visita o site.',
        ],
      ),
      LegalSection(
        heading: '3. Dados guardados no seu navegador',
        paragraphs: [
          'Para lembrar suas escolhas, o site guarda no armazenamento local do navegador o tema (claro ou escuro), o idioma (PT ou EN) e a última seção visitada. Essas preferências permanecem no seu dispositivo e não são enviadas a servidores do autor. Você pode apagá-las nas configurações de dados do site no navegador.',
        ],
      ),
      LegalSection(
        heading: '4. Cookies e rastreadores',
        paragraphs: [
          'Não usamos cookies de publicidade, ferramentas de análise de acesso (analytics), píxeis de anúncios nem mapas de calor. Nenhum script de rastreamento é carregado na versão publicada em Flutter.',
          'Fontes e recursos do aplicativo são carregados a partir dos arquivos publicados no próprio site. O HTML de referência contido no repositório pode usar recursos externos, mas não faz parte da versão Flutter publicada.',
          'Se isso mudar, esta política será atualizada e o consentimento será solicitado antes de qualquer rastreador ser ativado.',
        ],
      ),
      LegalSection(
        heading: '5. Hospedagem',
        paragraphs: [
          'O site é hospedado no GitHub Pages. Como qualquer servidor, o GitHub pode registrar dados técnicos de acesso, como endereço IP e tipo de navegador, conforme a política de privacidade do próprio GitHub. Esses registros do provedor são distintos das preferências locais armazenadas pelo aplicativo.',
        ],
      ),
      LegalSection(
        heading: '6. Links externos',
        paragraphs: [
          'Os links para LinkedIn, GitHub e outros portfólios, além dos atalhos de e-mail e telefone, podem abrir serviços ou aplicativos de terceiros que têm políticas próprias. Ao utilizar esses links, o tratamento realizado pelo terceiro segue as regras desse serviço.',
        ],
      ),
      LegalSection(
        heading: '7. Por quanto tempo os dados ficam guardados',
        paragraphs: [
          'Como não coletamos dados pessoais, não há base de dados de visitantes para reter. Os dados locais permanecem no navegador até você limpá-los.',
        ],
      ),
      LegalSection(
        heading: '8. Seus direitos (LGPD, art. 18)',
        paragraphs: [
          'Você pode pedir confirmação, acesso, correção ou exclusão de dados pessoais que tenha enviado por e-mail, pelo contato indicado acima.',
          'Para apagar os dados guardados no navegador, limpe os dados do site nas configurações do navegador.',
        ],
      ),
      LegalSection(
        heading: '9. Crianças e adolescentes',
        paragraphs: [
          'O site é informativo e não coleta dados de menores de idade.',
        ],
      ),
      LegalSection(
        heading: '10. Alterações',
        paragraphs: [
          'Esta política pode ser atualizada. A data no topo indica a versão vigente.',
        ],
      ),
    ],
  );

  static const _privacyEn = LegalDocument(
    title: 'Privacy Policy',
    updatedLabel: 'Last updated: $_privacyUpdated',
    sections: [
      LegalSection(
        heading: '1. Who runs this site',
        paragraphs: [
          'This site is run by Caio Calado de Araújo, Jaboatão dos Guararapes (PE, Brazil). Questions about this policy can be sent to caiocaladaraujo@gmail.com.',
        ],
      ),
      LegalSection(
        heading: '2. Data collected',
        paragraphs: [
          'The site has no forms, sign-up, login or checkout. We do not collect names, emails, phone numbers or other personal data from visitors.',
        ],
      ),
      LegalSection(
        heading: '3. Data stored in your browser',
        paragraphs: [
          'To remember your choices, the site stores your theme (light or dark), your language (PT or EN) and the last section you visited in browser local storage. These preferences stay on your device and are not sent to the author’s servers. You can delete them in the site-data settings of your browser.',
        ],
      ),
      LegalSection(
        heading: '4. Cookies and trackers',
        paragraphs: [
          'We do not use advertising cookies, analytics tools, ad pixels or heatmaps. No tracking script is loaded in the published Flutter version.',
          'The app’s fonts and resources are loaded from files published with the site. The reference HTML contained in the repository may use external resources, but it is not part of the published Flutter version.',
          'If this changes, this policy will be updated and consent will be requested before any tracker is enabled.',
        ],
      ),
      LegalSection(
        heading: '5. Hosting',
        paragraphs: [
          'The site is hosted on GitHub Pages. Like any server, GitHub may log technical access data, such as IP address and browser type, under GitHub’s own privacy policy. These provider logs are separate from the preferences stored locally by the app.',
        ],
      ),
      LegalSection(
        heading: '6. External links',
        paragraphs: [
          'Links to LinkedIn, GitHub and other portfolios, and email and phone shortcuts, may open third-party services or applications with their own policies. When you use these links, processing performed by the third party is governed by that service’s rules.',
        ],
      ),
      LegalSection(
        heading: '7. How long data is kept',
        paragraphs: [
          'Since we do not collect personal data, there is no visitor database to retain. Local data stays in your browser until you clear it.',
        ],
      ),
      LegalSection(
        heading: '8. Your rights (Brazilian LGPD, art. 18)',
        paragraphs: [
          'You may request confirmation, access, correction or deletion of personal data you have sent by email, using the contact above.',
          'To delete data stored in your browser, clear the site data in your browser settings.',
        ],
      ),
      LegalSection(
        heading: '9. Children and teenagers',
        paragraphs: [
          'The site is informational and does not collect data from minors.',
        ],
      ),
      LegalSection(
        heading: '10. Changes',
        paragraphs: [
          'This policy may be updated. The date at the top shows the current version.',
        ],
      ),
    ],
  );

  static const _termsPt = LegalDocument(
    title: 'Termos de Uso',
    updatedLabel: 'Última atualização: $_termsUpdated',
    sections: [
      LegalSection(
        heading: '1. Objeto',
        paragraphs: [
          'Este site é um portfólio profissional informativo, com experiência, projetos e habilidades de Caio Calado.',
        ],
      ),
      LegalSection(
        heading: '2. Uso permitido',
        paragraphs: [
          'Você pode navegar, consultar e compartilhar links do site. Não é permitido copiar o conteúdo para fins comerciais sem autorização, nem usar o site de forma que prejudique seu funcionamento.',
        ],
      ),
      LegalSection(
        heading: '3. Conteúdo e precisão',
        paragraphs: [
          'As informações são mantidas atualizadas na medida do possível, mas podem mudar sem aviso prévio. Números e resultados citados referem-se a projetos específicos e não são garantia de resultado.',
        ],
      ),
      LegalSection(
        heading: '4. Propriedade intelectual',
        paragraphs: [
          'Textos, layout e código deste site pertencem a Caio Calado, salvo indicação em contrário. Marcas, nomes de empresas e logotipos citados pertencem a seus respectivos titulares.',
        ],
      ),
      LegalSection(
        heading: '5. Software de terceiros',
        paragraphs: [
          'O site usa bibliotecas e fontes de código aberto, cada uma com sua licença. Elas podem ser consultadas na opção Licenças do rodapé.',
        ],
      ),
      LegalSection(
        heading: '6. Serviços e contratações',
        paragraphs: [
          'Este site não vende produtos nem assinaturas. Propostas de trabalho ou prestação de serviços são negociadas diretamente pelo contato e, se houver contratação, serão regidas por contrato específico.',
        ],
      ),
      LegalSection(
        heading: '7. Limitação de responsabilidade',
        paragraphs: [
          'O site é oferecido “como está”. Não garantimos disponibilidade ininterrupta e não nos responsabilizamos por danos decorrentes do uso das informações ou de links externos.',
        ],
      ),
      LegalSection(
        heading: '8. Lei aplicável e foro',
        paragraphs: [
          'Estes termos são regidos pela legislação brasileira. Fica eleito o foro da comarca de Jaboatão dos Guararapes (PE), sem prejuízo do direito do consumidor de escolher o foro de seu domicílio.',
        ],
      ),
    ],
  );

  static const _termsEn = LegalDocument(
    title: 'Terms of Use',
    updatedLabel: 'Last updated: $_termsUpdated',
    sections: [
      LegalSection(
        heading: '1. Purpose',
        paragraphs: [
          'This site is an informational professional portfolio presenting the experience, projects and skills of Caio Calado.',
        ],
      ),
      LegalSection(
        heading: '2. Permitted use',
        paragraphs: [
          'You may browse, read and share links to the site. Copying the content for commercial purposes without authorization, or using the site in a way that harms its operation, is not allowed.',
        ],
      ),
      LegalSection(
        heading: '3. Content and accuracy',
        paragraphs: [
          'Information is kept up to date as far as possible but may change without notice. Figures and results mentioned refer to specific projects and are not a guarantee of outcome.',
        ],
      ),
      LegalSection(
        heading: '4. Intellectual property',
        paragraphs: [
          'The texts, layout and code of this site belong to Caio Calado unless stated otherwise. Trademarks, company names and logos mentioned belong to their respective owners.',
        ],
      ),
      LegalSection(
        heading: '5. Third-party software',
        paragraphs: [
          'The site uses open-source libraries and fonts, each under its own license. They can be viewed under Licenses in the footer.',
        ],
      ),
      LegalSection(
        heading: '6. Services and engagements',
        paragraphs: [
          'This site does not sell products or subscriptions. Work or service proposals are negotiated directly through the contact and, if hired, are governed by a specific contract.',
        ],
      ),
      LegalSection(
        heading: '7. Limitation of liability',
        paragraphs: [
          'The site is provided “as is”. We do not guarantee uninterrupted availability and are not liable for damages arising from the use of the information or of external links.',
        ],
      ),
      LegalSection(
        heading: '8. Governing law and venue',
        paragraphs: [
          'These terms are governed by Brazilian law. The courts of Jaboatão dos Guararapes (PE, Brazil) are the venue, without prejudice to the consumer’s right to choose the venue of their domicile.',
        ],
      ),
    ],
  );
}
