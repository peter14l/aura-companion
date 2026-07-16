enum AuraState {
  idle,
  listening,
  thinking,
  speaking;

  factory AuraState.fromString(String value) {
    return AuraState.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AuraState.idle,
    );
  }
}

class HouseStatus {
  final bool connected;
  final DateTime timestamp;
  final RoomStatus room;
  final DeviceStates devices;
  final AuraState auraState;

  const HouseStatus({
    required this.connected,
    required this.timestamp,
    required this.room,
    required this.devices,
    required this.auraState,
  });

  factory HouseStatus.fromJson(Map<String, dynamic> json) {
    return HouseStatus(
      connected: json['connected'] as bool? ?? false,
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
      room: RoomStatus.fromJson(json['room'] as Map<String, dynamic>? ?? {}),
      devices: DeviceStates.fromJson(
          json['devices'] as Map<String, dynamic>? ?? {}),
      auraState: AuraState.fromString(json['aura_state'] as String? ?? 'idle'),
    );
  }

  factory HouseStatus.offline() => HouseStatus(
        connected: false,
        timestamp: DateTime.now(),
        room: const RoomStatus(
            occupied: false, temperatureC: null, gasAlert: false),
        devices: DeviceStates.offline(),
        auraState: AuraState.idle,
      );
}

class RoomStatus {
  final bool occupied;
  final double? temperatureC;
  final bool gasAlert;

  const RoomStatus({
    required this.occupied,
    this.temperatureC,
    required this.gasAlert,
  });

  factory RoomStatus.fromJson(Map<String, dynamic> json) {
    return RoomStatus(
      occupied: json['occupied'] as bool? ?? false,
      temperatureC: (json['temperature_c'] as num?)?.toDouble(),
      gasAlert: json['gas_alert'] as bool? ?? false,
    );
  }
}

class DeviceState {
  final bool on;
  final String source;
  final DateTime? lastChanged;

  const DeviceState({
    required this.on,
    required this.source,
    this.lastChanged,
  });

  factory DeviceState.fromJson(Map<String, dynamic> json) {
    return DeviceState(
      on: json['on'] as bool? ?? false,
      source: json['source'] as String? ?? 'unknown',
      lastChanged: json['last_changed'] != null
          ? DateTime.tryParse(json['last_changed'] as String)
          : null,
    );
  }

  factory DeviceState.offline() =>
      const DeviceState(on: false, source: 'unknown');
}

class DeviceStates {
  final DeviceState light;
  final DeviceState fan;
  final DeviceState door;

  const DeviceStates({
    required this.light,
    required this.fan,
    required this.door,
  });

  factory DeviceStates.fromJson(Map<String, dynamic> json) {
    return DeviceStates(
      light:
          DeviceState.fromJson(json['light'] as Map<String, dynamic>? ?? {}),
      fan: DeviceState.fromJson(json['fan'] as Map<String, dynamic>? ?? {}),
      door: DeviceState.fromJson(json['door'] as Map<String, dynamic>? ?? {}),
    );
  }

  factory DeviceStates.offline() => DeviceStates(
        light: DeviceState.offline(),
        fan: DeviceState.offline(),
        door: DeviceState.offline(),
      );

  DeviceStates copyWith({
    DeviceState? light,
    DeviceState? fan,
    DeviceState? door,
  }) {
    return DeviceStates(
      light: light ?? this.light,
      fan: fan ?? this.fan,
      door: door ?? this.door,
    );
  }
}
