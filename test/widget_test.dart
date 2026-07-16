import 'package:flutter_test/flutter_test.dart';
import 'package:aura_companion/models/house_status.dart';
import 'package:aura_companion/models/device_action.dart';

void main() {
  group('Full app smoke test (no widget rendering)', () {
    test('HouseStatus.offline creates valid offline state', () {
      final status = HouseStatus.offline();
      expect(status.connected, false);
      expect(status.auraState, AuraState.idle);
      expect(status.room.occupied, false);
      expect(status.devices.light.on, false);
      expect(status.devices.fan.on, false);
      expect(status.devices.door.on, false);
    });

    test('All DeviceAction apiKey values are correct', () {
      expect(DeviceAction.lightToggle.apiKey, 'light_toggle');
      expect(DeviceAction.fanToggle.apiKey, 'fan_toggle');
      expect(DeviceAction.doorLock.apiKey, 'door_lock');
      expect(DeviceAction.doorUnlock.apiKey, 'door_unlock');
    });

    test('AuraState has all expected values', () {
      expect(AuraState.values.length, 4);
      expect(AuraState.values, contains(AuraState.idle));
      expect(AuraState.values, contains(AuraState.listening));
      expect(AuraState.values, contains(AuraState.thinking));
      expect(AuraState.values, contains(AuraState.speaking));
    });
  });
}
