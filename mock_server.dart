import 'dart:io';
import 'dart:convert';

void main() async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  print('AURA Mock Server running on http://0.0.0.0:8080');

  final rng = DateTime.now().millisecond;

  final Map<String, dynamic> status = {
    'connected': true,
    'timestamp': DateTime.now().toUtc().toIso8601String(),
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
    'aura_state': 'idle',
  };

  final List<Map<String, dynamic>> events = [
    {
      'id': 'evt_00123',
      'timestamp': DateTime.now()
          .subtract(const Duration(minutes: 5))
          .toUtc()
          .toIso8601String(),
      'type': 'voice_command',
      'heard': "AURA, I'm going to sleep",
      'reply': 'Good night! Lights off, door locked.',
      'actions': ['light_off', 'door_lock'],
    },
    {
      'id': 'evt_00124',
      'timestamp': DateTime.now()
          .subtract(const Duration(minutes: 3))
          .toUtc()
          .toIso8601String(),
      'type': 'sensor_alert',
      'alert': 'gas_detected',
      'severity': 'critical',
    },
    {
      'id': 'evt_00125',
      'timestamp': DateTime.now()
          .subtract(const Duration(minutes: 2))
          .toUtc()
          .toIso8601String(),
      'type': 'auto_action',
      'reason': 'room_empty_timeout',
      'actions': ['light_off'],
    },
    {
      'id': 'evt_00126',
      'timestamp': DateTime.now()
          .subtract(const Duration(minutes: 1))
          .toUtc()
          .toIso8601String(),
      'type': 'manual_override',
      'actor': 'app',
      'actions': ['fan_on'],
    },
  ];

  await for (final request in server) {
    final path = request.uri.path;
    final method = request.method;

    print('[$method] $path');

    String responseBody;
    int statusCode = 200;

    if (path == '/ping') {
      responseBody = jsonEncode({'ok': true});
    } else if (path == '/status') {
      status['timestamp'] = DateTime.now().toUtc().toIso8601String();
      final states = ['idle', 'listening', 'thinking', 'speaking'];
      status['aura_state'] = states[rng % states.length];
      responseBody = jsonEncode(status);
    } else if (path.startsWith('/events')) {
      responseBody = jsonEncode(events);
    } else if (path == '/command' && method == 'POST') {
      final body = await utf8.decoder.bind(request).join();
      final data = jsonDecode(body) as Map<String, dynamic>;
      final action = data['action'] as String?;

      switch (action) {
        case 'light_toggle':
          status['devices']['light']['on'] =
              !(status['devices']['light']['on'] as bool);
          status['devices']['light']['source'] = 'manual';
        case 'fan_toggle':
          status['devices']['fan']['on'] =
              !(status['devices']['fan']['on'] as bool);
          status['devices']['fan']['source'] = 'manual';
        case 'door_lock':
          status['devices']['door']['on'] = true;
          status['devices']['door']['source'] = 'manual';
        case 'door_unlock':
          status['devices']['door']['on'] = false;
          status['devices']['door']['source'] = 'manual';
      }

      responseBody = jsonEncode(status['devices']);
    } else {
      statusCode = 404;
      responseBody = jsonEncode({'error': 'not_found'});
    }

    request.response
      ..statusCode = statusCode
      ..headers.set('Content-Type', 'application/json')
      ..headers.set('Access-Control-Allow-Origin', '*')
      ..write(responseBody);

    await request.response.close();
  }
}
