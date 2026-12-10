import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';

void main() {
  test('externalUri accepts only HTTP and HTTPS URLs', () {
    expect(externalUri('https://github.com/Kainato')?.host, 'github.com');
    expect(externalUri('http://example.com')?.scheme, 'http');
  });

  test('externalUri rejects dangerous, malformed and relative URLs', () {
    expect(externalUri('javascript:alert(1)'), isNull);
    expect(externalUri('data:text/html,<script>alert(1)</script>'), isNull);
    expect(externalUri('not a URL'), isNull);
    expect(externalUri('/portfolio'), isNull);
  });
}
