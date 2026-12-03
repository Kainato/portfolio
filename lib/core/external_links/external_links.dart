import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';

Uri mailUri(String email) => Uri(scheme: 'mailto', path: email);

Uri? phoneUri(String rawPhone) {
  final digits = rawPhone.replaceAll(RegExp(r'[^0-9+]'), '');
  if (digits.isEmpty) return null;
  return Uri(scheme: 'tel', path: digits);
}

Uri? externalUri(String url) => Uri.tryParse(url);

LinkTarget linkTargetFor(Uri? uri) {
  final isWeb = uri != null && (uri.isScheme('http') || uri.isScheme('https'));
  return isWeb ? LinkTarget.blank : LinkTarget.defaultTarget;
}

Future<void> launchMail(String email) async {
  await launchUrl(mailUri(email));
}

Future<void> launchPhone(String rawPhone) async {
  final uri = phoneUri(rawPhone);
  if (uri != null) await launchUrl(uri);
}
