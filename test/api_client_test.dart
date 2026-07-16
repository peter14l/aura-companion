import 'package:flutter_test/flutter_test.dart';
import 'package:aura_companion/services/aura_api_client.dart';
import 'package:aura_companion/models/device_action.dart';

void main() {
  group('AuraApiClient', () {
    late AuraApiClient client;

    setUp(() {
      client = AuraApiClient(baseUrl: 'http://localhost:8080');
    });

    test('can be created with base URL', () {
      expect(client, isNotNull);
      expect(client.baseUrl, 'http://localhost:8080');
    });

    test('can update base URL', () {
      client.baseUrl = 'http://192.168.1.100:8080';
      expect(client.baseUrl, 'http://192.168.1.100:8080');
    });

    test('ping returns false when server is unreachable', () async {
      final result = await client.ping();
      expect(result, false);
    });

    test('getStatus returns offline when server is unreachable', () async {
      final status = await client.getStatus();
      expect(status.connected, false);
    });

    test('getEvents returns empty list when server is unreachable', () async {
      final events = await client.getEvents();
      expect(events, isEmpty);
    });

    test('sendCommand returns null when server is unreachable', () async {
      final result = await client.sendCommand(DeviceAction.lightToggle);
      expect(result, null);
    });

    test('getEvents with since parameter does not crash', () async {
      final events = await client.getEvents(
        since: DateTime.now().subtract(const Duration(hours: 1)),
      );
      expect(events, isEmpty);
    });

    test('sendCommand with all action types does not crash', () async {
      final actions = [
        DeviceAction.lightToggle,
        DeviceAction.fanToggle,
        DeviceAction.doorLock,
        DeviceAction.doorUnlock,
      ];

      for (final action in actions) {
        final result = await client.sendCommand(action);
        expect(result, null);
      }
    });
  });
}
