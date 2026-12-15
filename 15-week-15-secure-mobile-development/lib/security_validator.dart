/// Konfigurasi URL API per environment (bukan secret).
const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://staging.example.ac.id',
);

/// Abstraksi penyimpanan token agar dapat diuji dengan implementasi palsu
/// dan diikat ke flutter_secure_storage pada build produksi.
abstract interface class TokenStore {
  Future<void> save(String access, String refresh);
  Future<String?> readAccess();
  Future<void> clear();
}

/// Implementasi in-memory untuk pengujian unit dan verifikasi siklus hidup token.
class InMemoryTokenStore implements TokenStore {
  String? _access;
  String? _refresh;

  @override
  Future<void> save(String access, String refresh) async {
    _access = access;
    _refresh = refresh;
  }

  @override
  Future<String?> readAccess() async => _access;

  Future<String?> readRefresh() async => _refresh;

  @override
  Future<void> clear() async {
    _access = null;
    _refresh = null;
  }
}

class SecurityValidator {
  const SecurityValidator();

  bool isHttpsUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty;
  }

  String sanitizeInput(String input) {
    return input.replaceAll(RegExp(r'[<>]'), '').trim();
  }

  /// Menyamarkan token/kredensial sebelum ditulis ke log diagnostik.
  String redactSensitiveLog(String message) {
    return message
        .replaceAll(
          RegExp(r'Bearer\s+[A-Za-z0-9\-._~+/]+=*', caseSensitive: false),
          'Bearer [REDACTED]',
        )
        .replaceAllMapped(
          RegExp(r'(token|password|api[_-]?key)=([^\s&]+)', caseSensitive: false),
          (m) => '${m.group(1)}=[REDACTED]',
        );
  }
}
