import 'package:flutter_test/flutter_test.dart';
import 'package:aura_companion/models/house_status.dart';
import 'package:aura_companion/models/aura_event.dart';
import 'package:aura_companion/models/device_action.dart';

void main() {
  group('HouseStatus', () {
    test('parses from JSON correctly', () {
      final json = {
        'connected': true,
        'timestamp': '2026-07-16T21:04:33Z',
        'room': {
          'occupied': true,
          'temperature_c': 24.6,
          'gas_alert': false,
        },
        'devices': {
          'light': {'on': true, 'source': 'voice'},
          'fan': {'on': false, 'source': 'manual'},
          'door': {'on': true, 'source': 'voice'},
        },
        'aura_state': 'listening',
      };

      final status = HouseStatus.fromJson(json);

      expect(status.connected, true);
      expect(status.room.occupied, true);
      expect(status.room.temperatureC, 24.6);
      expect(status.room.gasAlert, false);
      expect(status.devices.light.on, true);
      expect(status.devices.light.source, 'voice');
      expect(status.devices.fan.on, false);
      expect(status.devices.fan.source, 'manual');
      expect(status.devices.door.on, true);
      expect(status.auraState, AuraState.listening);
    });

    test('handles missing fields gracefully', () {
      final json = <String, dynamic>{};
      final status = HouseStatus.fromJson(json);

      expect(status.connected, false);
      expect(status.room.occupied, false);
      expect(status.room.temperatureC, null);
      expect(status.room.gasAlert, false);
      expect(status.devices.light.on, false);
      expect(status.devices.fan.on, false);
      expect(status.devices.door.on, false);
      expect(status.auraState, AuraState.idle);
    });

    test('offline factory returns correct defaults', () {
      final status = HouseStatus.offline();

      expect(status.connected, false);
      expect(status.room.occupied, false);
      expect(status.room.gasAlert, false);
      expect(status.auraState, AuraState.idle);
    });

    test('parses all aura states correctly', () {
      for (final stateName in ['idle', 'listening', 'thinking', 'speaking']) {
        final json = {
          'connected': true,
          'timestamp': '2026-07-16T21:04:33Z',
          'room': {'occupied': false, 'gas_alert': false},
          'devices': {
            'light': {'on': false, 'source': 'manual'},
            'fan': {'on': false, 'source': 'manual'},
            'door': {'on': false, 'source': 'manual'},
          },
          'aura_state': stateName,
        };

        final status = HouseStatus.fromJson(json);
        expect(status.auraState.name, stateName);
      }
    });

    test('handles invalid aura state string', () {
      final json = {
        'connected': true,
        'timestamp': '2026-07-16T21:04:33Z',
        'room': {'occupied': false, 'gas_alert': false},
        'devices': {
          'light': {'on': false, 'source': 'manual'},
          'fan': {'on': false, 'source': 'manual'},
          'door': {'on': false, 'source': 'manual'},
        },
        'aura_state': 'invalid_state',
      };

      final status = HouseStatus.fromJson(json);
      expect(status.auraState, AuraState.idle);
    });
  });

  group('RoomStatus', () {
    test('parses from JSON correctly', () {
      final json = {
        'occupied': true,
        'temperature_c': 22.3,
        'gas_alert': true,
      };

      final room = RoomStatus.fromJson(json);

      expect(room.occupied, true);
      expect(room.temperatureC, 22.3);
      expect(room.gasAlert, true);
    });

    test('handles null temperature', () {
      final json = {
        'occupied': false,
        'gas_alert': false,
      };

      final room = RoomStatus.fromJson(json);

      expect(room.temperatureC, null);
    });
  });

  group('DeviceState', () {
    test('parses from JSON correctly', () {
      final json = {
        'on': true,
        'source': 'auto',
      };

      final device = DeviceState.fromJson(json);

      expect(device.on, true);
      expect(device.source, 'auto');
      expect(device.lastChanged, null);
    });

    test('parses last_changed timestamp', () {
      final json = {
        'on': true,
        'source': 'voice',
        'last_changed': '2026-07-16T21:04:33Z',
      };

      final device = DeviceState.fromJson(json);
      expect(device.lastChanged, isNotNull);
    });

    test('offline factory returns correct defaults', () {
      final device = DeviceState.offline();
      expect(device.on, false);
      expect(device.source, 'unknown');
    });
  });

  group('DeviceStates', () {
    test('parses from JSON correctly', () {
      final json = {
        'light': {'on': true, 'source': 'voice'},
        'fan': {'on': false, 'source': 'manual'},
        'door': {'on': true, 'source': 'auto'},
      };

      final devices = DeviceStates.fromJson(json);

      expect(devices.light.on, true);
      expect(devices.fan.on, false);
      expect(devices.door.on, true);
    });

    test('offline factory returns all devices off', () {
      final devices = DeviceStates.offline();
      expect(devices.light.on, false);
      expect(devices.fan.on, false);
      expect(devices.door.on, false);
    });

    test('copyWith creates correct copy', () {
      final original = DeviceStates.offline();
      final modified = original.copyWith(
        light: const DeviceState(on: true, source: 'manual'),
      );

      expect(modified.light.on, true);
      expect(modified.fan.on, false);
      expect(modified.door.on, false);
    });
  });

  group('AuraEvent', () {
    test('parses voice command event', () {
      final json = {
        'id': 'evt_001',
        'timestamp': '2026-07-16T21:04:33Z',
        'type': 'voice_command',
        'heard': 'Hello AURA',
        'reply': 'Hello!',
        'actions': ['light_on'],
      };

      final event = AuraEvent.fromJson(json);

      expect(event.id, 'evt_001');
      expect(event.type, 'voice_command');
      expect(event.heard, 'Hello AURA');
      expect(event.reply, 'Hello!');
      expect(event.actions, ['light_on']);
      expect(event.isVoiceCommand, true);
      expect(event.isSensorAlert, false);
    });

    test('parses sensor alert event', () {
      final json = {
        'id': 'evt_002',
        'timestamp': '2026-07-16T21:04:33Z',
        'type': 'sensor_alert',
        'alert': 'gas_detected',
        'severity': 'critical',
      };

      final event = AuraEvent.fromJson(json);

      expect(event.isSensorAlert, true);
      expect(event.isCritical, true);
      expect(event.displayTitle, 'Gas Detected');
    });

    test('parses auto action event', () {
      final json = {
        'id': 'evt_003',
        'timestamp': '2026-07-16T21:04:33Z',
        'type': 'auto_action',
        'reason': 'room_empty_timeout',
        'actions': ['light_off'],
      };

      final event = AuraEvent.fromJson(json);

      expect(event.isAutoAction, true);
      expect(event.displayTitle, 'Auto: Room empty timeout');
    });

    test('parses manual override event', () {
      final json = {
        'id': 'evt_004',
        'timestamp': '2026-07-16T21:04:33Z',
        'type': 'manual_override',
        'actor': 'app',
        'actions': ['fan_on'],
      };

      final event = AuraEvent.fromJson(json);

      expect(event.isManualOverride, true);
      expect(event.displayTitle, 'Manual: fan on');
      expect(event.displaySubtitle, 'From app');
    });

    test('handles missing fields gracefully', () {
      final json = <String, dynamic>{
        'id': 'evt_005',
        'timestamp': '2026-07-16T21:04:33Z',
        'type': 'system',
      };

      final event = AuraEvent.fromJson(json);

      expect(event.heard, null);
      expect(event.reply, null);
      expect(event.actions, null);
      expect(event.isSystem, true);
    });
  });

  group('DeviceAction', () {
    test('apiKey returns correct values', () {
      expect(DeviceAction.lightToggle.apiKey, 'light_toggle');
      expect(DeviceAction.fanToggle.apiKey, 'fan_toggle');
      expect(DeviceAction.doorLock.apiKey, 'door_lock');
      expect(DeviceAction.doorUnlock.apiKey, 'door_unlock');
    });
  });
}
