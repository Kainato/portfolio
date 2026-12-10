import 'package:url_launcher/link.dart';
import 'package:url_launcher/url_launcher.dart';

Uri mailUri(String email) => Uri(scheme: 'mailto', path: email);

Uri? phoneUri(String rawPhone) {
  final digits = rawPhone.replaceAll(RegExp(r'[^0-9+]'), '');
  if (digits.isEmpty) return null;
  return Uri(scheme: 'tel', path: digits);
}

Uri? externalUri(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null) return null;
  if (!uri.isScheme('http') && !uri.isScheme('https')) return null;
  if (!uri.hasAuthority) return null;
  return uri;
}

LinkTarget linkTargetFor(Uri? uri) {
  final isWeb = uri != null && (uri.isScheme('http') || uri.isScheme('https'));
  return isWeb ? LinkTarget.blank : LinkTarget.defaultTarget;
}

/// Returns `true` when the platform reports that the link was opened.
Future<bool> launchMail(String email) => launchUrl(mailUri(email));

/// Returns `false` when the number is invalid or the platform cannot open it.
Future<bool> launchPhone(String rawPhone) async {
  final uri = phoneUri(rawPhone);
  if (uri == null) return false;
  return launchUrl(uri);
}
