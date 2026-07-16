import 'package:flutter_test/flutter_test.dart';
import 'package:aura_companion/models/aura_event.dart';

void main() {
  group('AuraEvent display formatting', () {
    test('voice command shows heard and reply', () {
      final event = AuraEvent(
        id: 'evt_1',
        timestamp: DateTime.now(),
        type: 'voice_command',
        heard: 'Turn on the lights',
        reply: 'Lights are now on',
        actions: ['light_on'],
      );

      expect(event.displayTitle, 'Voice Command');
      expect(event.displaySubtitle, 'Lights are now on');
    });

    test('sensor alert with gas_detected', () {
      final event = AuraEvent(
        id: 'evt_2',
        timestamp: DateTime.now(),
        type: 'sensor_alert',
        alert: 'gas_detected',
        severity: 'critical',
      );

      expect(event.displayTitle, 'Gas Detected');
      expect(event.isCritical, true);
    });

    test('sensor alert with non-critical severity', () {
      final event = AuraEvent(
        id: 'evt_3',
        timestamp: DateTime.now(),
        type: 'sensor_alert',
        alert: 'motion_detected',
        severity: 'warning',
      );

      expect(event.isCritical, false);
      expect(event.displayTitle, contains('MOTION DETECTED'));
    });

    test('auto action with room_empty_timeout', () {
      final event = AuraEvent(
        id: 'evt_4',
        timestamp: DateTime.now(),
        type: 'auto_action',
        reason: 'room_empty_timeout',
        actions: ['light_off'],
      );

      expect(event.displayTitle, 'Auto: Room empty timeout');
    });

    test('auto action with other reason', () {
      final event = AuraEvent(
        id: 'evt_5',
        timestamp: DateTime.now(),
        type: 'auto_action',
        reason: 'energy_saving',
        actions: ['fan_off'],
      );

      expect(event.displayTitle, 'Auto: energy saving');
    });

    test('manual override from app', () {
      final event = AuraEvent(
        id: 'evt_6',
        timestamp: DateTime.now(),
        type: 'manual_override',
        actor: 'app',
        actions: ['fan_on'],
      );

      expect(event.displayTitle, 'Manual: fan on');
      expect(event.displaySubtitle, 'From app');
    });

    test('manual override from other actor', () {
      final event = AuraEvent(
        id: 'evt_7',
        timestamp: DateTime.now(),
        type: 'manual_override',
        actor: 'voice',
        actions: ['light_toggle'],
      );

      expect(event.displaySubtitle, 'From voice');
    });

    test('system event', () {
      final event = AuraEvent(
        id: 'evt_8',
        timestamp: DateTime.now(),
        type: 'system',
      );

      expect(event.displayTitle, 'System');
      expect(event.displaySubtitle, null);
    });

    test('unknown event type', () {
      final event = AuraEvent(
        id: 'evt_9',
        timestamp: DateTime.now(),
        type: 'unknown_type',
      );

      expect(event.displayTitle, 'unknown_type');
    });
  });
}
