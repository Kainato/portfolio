import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/data/contact_link.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';

import '../../../core/localization/app_language.dart';

class ContactFormSection extends StatefulWidget {
  const ContactFormSection({super.key});

  @override
  State<ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends State<ContactFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyController = TextEditingController();
  final _messageController = TextEditingController();
  String _dialCode = '+55';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _companyController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.sizeOf(context).width < 560;
    return ProfileCard(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionTitle(title: tr('Escrever para Caio')),
            const SizedBox(height: 6),
            Text(
              tr(
                'Sua mensagem chega no e-mail de Caio, e a resposta vem direto para o seu.',
              ),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 18),
            if (isNarrow)
              Column(
                children: [
                  _textField(_nameController, 'Seu nome', required: true),
                  const SizedBox(height: 12),
                  _textField(
                    _emailController,
                    'Seu e-mail',
                    required: true,
                    email: true,
                  ),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _textField(
                      _nameController,
                      'Seu nome',
                      required: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _textField(
                      _emailController,
                      'Seu e-mail',
                      required: true,
                      email: true,
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 12),
            _phoneField(),
            const SizedBox(height: 12),
            _textField(_companyController, 'Empresa (opcional)'),
            const SizedBox(height: 12),
            _textField(
              _messageController,
              'Mensagem',
              required: true,
              maxLines: 5,
              minLines: 3,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 14,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.send_outlined, size: 18),
                  label: Text(tr('Enviar mensagem')),
                ),
                TextButton.icon(
                  onPressed: () => _openResume(context),
                  icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                  label: Text(tr('Currículo em PDF')),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final link in ContactLink.contactLinks.where(
                  (link) =>
                      link.type == ContactLinkType.email ||
                      link.type == ContactLinkType.phone,
                ))
                  TextButton.icon(
                    onPressed: () => openExternalUrl(context, link.url),
                    icon: Icon(link.icon, size: 16),
                    label: Text(link.value),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool required = false,
    bool email = false,
    int minLines = 1,
    int maxLines = 1,
  }) => TextFormField(
    controller: controller,
    minLines: minLines,
    maxLines: maxLines,
    keyboardType: email ? TextInputType.emailAddress : TextInputType.text,
    decoration: InputDecoration(
      labelText: tr(label),
      border: const OutlineInputBorder(),
      isDense: true,
    ),
    validator: (value) {
      final text = value?.trim() ?? '';
      if (required && text.isEmpty) return tr('Campo obrigatório');
      if (email &&
          text.isNotEmpty &&
          !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(text)) {
        return tr('Informe um e-mail válido');
      }
      return null;
    },
  );

  Widget _phoneField() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        width: 120,
        child: DropdownButtonFormField<String>(
          initialValue: _dialCode,
          decoration: InputDecoration(
            labelText: tr('País'),
            border: const OutlineInputBorder(),
            isDense: true,
          ),
          items: const [
            DropdownMenuItem(value: '+55', child: Text('🇧🇷 +55')),
            DropdownMenuItem(value: '+1', child: Text('🇺🇸 +1')),
            DropdownMenuItem(value: '+351', child: Text('🇵🇹 +351')),
            DropdownMenuItem(value: '+44', child: Text('🇬🇧 +44')),
          ],
          onChanged: (value) => setState(() => _dialCode = value ?? '+55'),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: tr('Telefone ou WhatsApp (opcional)'),
            border: const OutlineInputBorder(),
            isDense: true,
          ),
        ),
      ),
    ],
  );

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await _sendContactEmail();
  }

  /// Isolated so this can later be replaced with a Formspree/API request.
  Future<void> _sendContactEmail() async {
    final phone = _phoneController.text.trim();
    final body = [
      '${tr('Nome')}: ${_nameController.text.trim()}',
      '${tr('E-mail')}: ${_emailController.text.trim()}',
      if (phone.isNotEmpty) '${tr('Telefone')}: $_dialCode $phone',
      if (_companyController.text.trim().isNotEmpty)
        '${tr('Empresa')}: ${_companyController.text.trim()}',
      '',
      _messageController.text.trim(),
    ].join('\n');
    final recipient = ContactLink.contactLinks
        .firstWhere((link) => link.type == ContactLinkType.email)
        .value;
    final emailUri = Uri(
      scheme: 'mailto',
      path: recipient,
      queryParameters: {
        'subject': tr('Mensagem enviada pelo portfólio'),
        'body': body,
      },
    );
    if (mounted) await openExternalUrl(context, emailUri.toString());
  }

  void _openResume(BuildContext context) {
    final url = Uri.base.resolve('assets/${PortfolioData.profile.resumeAsset}');
    openExternalUrl(context, url.toString());
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
  );
}
