import 'package:flutter_test/flutter_test.dart';
import 'package:air_vault_flutter/models/health_status.dart';

void main() {
  group('HealthStatus', () {
    test('treats "ok" as healthy', () {
      final s = HealthStatus.fromJson({'status': 'ok', 'version': '1.0.0'});
      expect(s.isHealthy, isTrue);
      expect(s.version, '1.0.0');
    });

    test('is case-insensitive', () {
      expect(HealthStatus.fromJson({'status': 'HEALTHY'}).isHealthy, isTrue);
    });

    test('treats unknown status as not healthy', () {
      expect(HealthStatus.fromJson({'status': 'down'}).isHealthy, isFalse);
    });

    test('handles a missing status field', () {
      final s = HealthStatus.fromJson({});
      expect(s.status, 'unknown');
      expect(s.isHealthy, isFalse);
    });
  });
}