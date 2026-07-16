class AuraEvent {
  final String id;
  final DateTime timestamp;
  final String type;
  final String? heard;
  final String? reply;
  final List<String>? actions;
  final String? alert;
  final String? severity;
  final String? reason;
  final String? actor;

  const AuraEvent({
    required this.id,
    required this.timestamp,
    required this.type,
    this.heard,
    this.reply,
    this.actions,
    this.alert,
    this.severity,
    this.reason,
    this.actor,
  });

  factory AuraEvent.fromJson(Map<String, dynamic> json) {
    return AuraEvent(
      id: json['id'] as String? ?? '',
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
      type: json['type'] as String? ?? 'system',
      heard: json['heard'] as String?,
      reply: json['reply'] as String?,
      actions: json['actions'] != null
          ? List<String>.from(json['actions'] as List)
          : null,
      alert: json['alert'] as String?,
      severity: json['severity'] as String?,
      reason: json['reason'] as String?,
      actor: json['actor'] as String?,
    );
  }

  bool get isVoiceCommand => type == 'voice_command';
  bool get isSensorAlert => type == 'sensor_alert';
  bool get isAutoAction => type == 'auto_action';
  bool get isManualOverride => type == 'manual_override';
  bool get isSystem => type == 'system';

  bool get isCritical =>
      isSensorAlert && severity == 'critical';

  String get displayTitle {
    switch (type) {
      case 'voice_command':
        return 'Voice Command';
      case 'sensor_alert':
        return _formatAlertTitle();
      case 'auto_action':
        return _formatAutoTitle();
      case 'manual_override':
        return _formatManualTitle();
      case 'system':
        return 'System';
      default:
        return type;
    }
  }

  String _formatAlertTitle() {
    if (alert == 'gas_detected') return 'Gas Detected';
    return alert?.replaceAll('_', ' ').toUpperCase() ?? 'Alert';
  }

  String _formatAutoTitle() {
    if (reason == 'room_empty_timeout') {
      return 'Auto: Room empty timeout';
    }
    return 'Auto: ${reason?.replaceAll('_', ' ') ?? 'action'}';
  }

  String _formatManualTitle() {
    final actionList = actions?.join(', ') ?? '';
    return 'Manual: ${actionList.replaceAll('_', ' ')}';
  }

  String? get displaySubtitle {
    switch (type) {
      case 'voice_command':
        return reply;
      case 'sensor_alert':
        return alert?.replaceAll('_', ' ');
      case 'auto_action':
        return actions?.map((a) => a.replaceAll('_', ' ')).join(', ');
      case 'manual_override':
        return actor == 'app' ? 'From app' : 'From $actor';
      default:
        return null;
    }
  }
}
