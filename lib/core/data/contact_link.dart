import 'package:flutter/material.dart';

/// Tipos de canais de contato que podem ser apresentados no portfólio.
enum ContactLinkType { phone, email, linkedin, github, website }

/// Dados e apresentação de um canal de contato do portfólio.
///
/// Parâmetros:
/// - `type`: tipo do canal, como e-mail ou LinkedIn.
/// - `label`: nome curto do canal.
/// - `value`: endereço ou identificador mostrado na tela.
/// - `url`: endereço aberto quando o canal é selecionado.
/// - `icon`: ícone que representa o canal.
class ContactLink {
  final ContactLinkType type;
  final String label;
  final String value;
  final String url;
  final IconData icon;

  const ContactLink({
    required this.type,
    required this.label,
    required this.value,
    required this.url,
    required this.icon,
  });

  // Links de contato exibidos na seção de contato do aplicativo
  static const List<ContactLink> contactLinks = [
    ContactLink(
      type: ContactLinkType.phone,
      label: 'Telefone / WhatsApp',
      value: '+55 (81) 99211-3718',
      url: 'https://wa.me/5581992113718',
      icon: Icons.phone_outlined,
    ),
    ContactLink(
      type: ContactLinkType.email,
      label: 'E-mail',
      value: 'caiocaladaraujo@gmail.com',
      url: 'mailto:caiocaladaraujo@gmail.com',
      icon: Icons.email_outlined,
    ),
    ContactLink(
      type: ContactLinkType.linkedin,
      label: 'LinkedIn',
      value: 'linkedin.com/in/kainato',
      url: 'https://www.linkedin.com/in/kainato',
      icon: Icons.business_center_outlined,
    ),
    ContactLink(
      type: ContactLinkType.github,
      label: 'GitHub',
      value: 'github.com/Kainato',
      url: 'https://github.com/Kainato',
      icon: Icons.code,
    ),
  ];
}
