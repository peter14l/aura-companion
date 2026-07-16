enum DeviceAction {
  lightToggle,
  fanToggle,
  doorLock,
  doorUnlock;

  String get apiKey {
    switch (this) {
      case DeviceAction.lightToggle:
        return 'light_toggle';
      case DeviceAction.fanToggle:
        return 'fan_toggle';
      case DeviceAction.doorLock:
        return 'door_lock';
      case DeviceAction.doorUnlock:
        return 'door_unlock';
    }
  }

  factory DeviceAction.fromString(String action) {
    switch (action) {
      case 'light_toggle':
        return DeviceAction.lightToggle;
      case 'fan_toggle':
        return DeviceAction.fanToggle;
      case 'door_lock':
        return DeviceAction.doorLock;
      case 'door_unlock':
        return DeviceAction.doorUnlock;
      default:
        return DeviceAction.lightToggle;
    }
  }
}
