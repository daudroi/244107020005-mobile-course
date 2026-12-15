class ErrorReporter {
  final List<String> _logs = [];

  List<String> get logs => List.unmodifiable(_logs);

  void recordError(Object error) {
    _logs.add(error.toString());
  }
}

/// Pelacak event Analytics non-sensitif yang menyaring kunci PII/rahasia.
class AnalyticsTracker {
  static const _blockedKeys = {'email', 'token', 'password', 'nik', 'phone'};

  final List<Map<String, Object>> _events = [];

  List<Map<String, Object>> get events => List.unmodifiable(_events);

  void logEvent(String name, {Map<String, Object> parameters = const {}}) {
    final sanitized = <String, Object>{};
    for (final entry in parameters.entries) {
      if (_blockedKeys.contains(entry.key.toLowerCase())) {
        sanitized[entry.key] = '[REDACTED]';
      } else {
        sanitized[entry.key] = entry.value;
      }
    }
    _events.add({'name': name, 'parameters': sanitized});
  }
}
