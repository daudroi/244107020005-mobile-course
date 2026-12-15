import 'package:flutter_test/flutter_test.dart';
import 'package:week15_secure_mobile_development/security_validator.dart';

void main() {
  const validator = SecurityValidator();

  group('SecurityValidator', () {
    test('hanya menerima URL HTTPS yang valid', () {
      expect(validator.isHttpsUrl('https://api.kampus.ac.id/v1'), isTrue);
      expect(validator.isHttpsUrl('http://api.kampus.ac.id/v1'), isFalse);
    });

    test('membersihkan karakter berbahaya dari input', () {
      expect(
        validator.sanitizeInput(' <script>alert(1)</script> '),
        'scriptalert(1)/script',
      );
    });

    test('menyamarkan bearer token dan kredensial pada log', () {
      final redacted = validator.redactSensitiveLog(
        'GET https://api.kampus.ac.id?token=secret123 Authorization: Bearer abc.def.ghi',
      );
      expect(redacted, contains('token=[REDACTED]'));
      expect(redacted, contains('Bearer [REDACTED]'));
      expect(redacted, isNot(contains('secret123')));
      expect(redacted, isNot(contains('abc.def.ghi')));
    });
  });

  group('TokenStore lifecycle', () {
    test('logout menghapus access dan refresh token', () async {
      final store = InMemoryTokenStore();
      await store.save('access-xyz', 'refresh-xyz');
      expect(await store.readAccess(), 'access-xyz');

      await store.clear();
      expect(await store.readAccess(), isNull);
      expect(await store.readRefresh(), isNull);
    });
  });
}
