import 'package:flutter_test/flutter_test.dart';
import 'package:week14_deployment_monitoring/error_reporter.dart';

void main() {
  test('ErrorReporter mencatat error produksi', () {
    final reporter = ErrorReporter();
    reporter.recordError(StateError('Database timeout'));
    expect(reporter.logs, hasLength(1));
    expect(reporter.logs.first, contains('Database timeout'));
  });

  test('AnalyticsTracker mencatat event non-sensitif dan menyamarkan PII', () {
    final tracker = AnalyticsTracker();
    tracker.logEvent(
      'beta_feedback_sent',
      parameters: {'screen_name': 'home', 'email': 'user@example.ac.id'},
    );

    expect(tracker.events, hasLength(1));
    final params = tracker.events.first['parameters'] as Map<String, Object>;
    expect(params['screen_name'], 'home');
    expect(params['email'], '[REDACTED]');
  });
}
