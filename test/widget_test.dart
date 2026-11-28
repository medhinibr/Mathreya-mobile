import 'package:flutter_test/flutter_test.dart';
import 'package:mathreya_app/main.dart';

void main() {
  test('Mathreya website uses its secure production URL', () {
    final websiteUri = Uri.parse(mathreyaWebsiteUri);

    expect(websiteUri.scheme, 'https');
    expect(websiteUri.host, 'mathreya-web.vercel.app');
  });
}
