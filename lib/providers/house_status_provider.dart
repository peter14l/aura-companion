import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/house_status.dart';
import '../models/aura_event.dart';
import '../services/aura_api_client.dart';
import '../services/notification_service.dart';

final apiClientProvider = StateProvider<AuraApiClient>((ref) {
  final baseUrl = ref.watch(baseUrlProvider);
  return AuraApiClient(baseUrl: baseUrl);
});

final baseUrlProvider = StateProvider<String>((ref) {
  return 'http://192.168.1.42:8080';
});

final isConnectedProvider = StateProvider<bool>((ref) {
  return false;
});

final lastSeenEventIdsProvider = StateProvider<Set<String>>((ref) {
  return {};
});

final houseStatusProvider =
    StateNotifierProvider<HouseStatusNotifier, HouseStatus>((ref) {
  return HouseStatusNotifier(ref);
});

class HouseStatusNotifier extends StateNotifier<HouseStatus> {
  final Ref ref;
  Timer? _statusTimer;
  Timer? _eventsTimer;
  Timer? _pingTimer;
  bool _isPolling = false;

  HouseStatusNotifier(this.ref) : super(HouseStatus.offline());

  void startPolling() {
    if (_isPolling) return;
    _isPolling = true;

    _pollStatus();
    _pollEvents();
    _statusTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) => _pollStatus(),
    );
    _eventsTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => _pollEvents(),
    );
    _pingTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => _checkPing(),
    );
  }

  void stopPolling() {
    _isPolling = false;
    _statusTimer?.cancel();
    _eventsTimer?.cancel();
    _pingTimer?.cancel();
  }

  void updateBaseUrl(String url) {
    ref.read(baseUrlProvider.notifier).state = url;
    ref.read(apiClientProvider.notifier).state =
        AuraApiClient(baseUrl: url);
  }

  Future<void> _pollStatus() async {
    final client = ref.read(apiClientProvider);
    final status = await client.getStatus();
    if (mounted) {
      state = status;
      ref.read(isConnectedProvider.notifier).state = status.connected;

      if (status.room.gasAlert) {
        _handleGasAlert();
      }
    }
  }

  Future<void> _pollEvents() async {
    final client = ref.read(apiClientProvider);
    final events = await client.getEvents();
    if (mounted && events.isNotEmpty) {
      _handleNewEvents(events);
      ref.read(eventsProvider.notifier).updateEvents(events);
    }
  }

  Future<void> _checkPing() async {
    final client = ref.read(apiClientProvider);
    final isOnline = await client.ping();
    if (mounted) {
      ref.read(isConnectedProvider.notifier).state = isOnline;
      if (!isOnline && state.connected) {
        state = HouseStatus.offline();
      }
    }
  }

  void _handleGasAlert() {
    final lastSeen = ref.read(lastSeenEventIdsProvider);
    final eventNotifier = ref.read(eventsProvider.notifier);
    final events = eventNotifier.state;

    for (final event in events) {
      if (event.isSensorAlert &&
          event.alert == 'gas_detected' &&
          !lastSeen.contains(event.id)) {
        ref.read(lastSeenEventIdsProvider.notifier).state = {
          ...lastSeen,
          event.id,
        };
        NotificationService().showCriticalAlert(
          title: 'Gas Detected',
          body: 'Check the kitchen immediately',
        );
        break;
      }
    }
  }

  void _handleNewEvents(List<AuraEvent> events) {
    final lastSeen = ref.read(lastSeenEventIdsProvider);
    final newEvents =
        events.where((e) => !lastSeen.contains(e.id)).toList();

    if (newEvents.isEmpty) return;

    final updatedIds = <String>{...lastSeen};
    for (final event in newEvents) {
      updatedIds.add(event.id);

      if (event.isSensorAlert ||
          (event.isAutoAction &&
              event.reason == 'room_empty_timeout')) {
        NotificationService().showStandardNotification(
          title: event.displayTitle,
          body: event.displaySubtitle ?? 'New event from AURA',
        );
      }
    }
    ref.read(lastSeenEventIdsProvider.notifier).state = updatedIds;
  }

  @override
  void dispose() {
    stopPolling();
    super.dispose();
  }
}

final eventsProvider =
    StateNotifierProvider<EventsNotifier, List<AuraEvent>>((ref) {
  return EventsNotifier();
});

class EventsNotifier extends StateNotifier<List<AuraEvent>> {
  EventsNotifier() : super([]);

  void updateEvents(List<AuraEvent> events) {
    state = events;
  }

  void clearEvents() {
    state = [];
  }
}
