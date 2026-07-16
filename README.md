# AURA Companion

**The Nervous System of AURA HomeOS** — a Flutter mobile app for the Arduino Physical AI Challenge India 2026.

AURA Companion is the human-facing control room for AURA HomeOS, a physical smart-home demo running on an Arduino UNO Q. The board handles sensing (gas, temperature, motion, camera), thinking (Groq LLM), and acting (relays, servo). The app shows what AURA is doing in real time, lets a human override actions, and pushes safety alerts.

## Features

- **Live House Status** — Room occupancy, temperature, air quality, device states
- **Activity Feed** — Reverse-chronological timeline of voice commands, sensor alerts, auto actions, and manual overrides
- **Device Controls** — Toggle light, fan, and door lock from your phone
- **Safety Alerts** — Push notifications for gas detection and unattended room timeouts
- **Offline Handling** — Graceful banner when the board disconnects
- **Glassmorphism UI** — Dark theme with translucent cards, animated status indicators, floating pill navbar

## Architecture

```
Flutter App (this repo)  ←→  Arduino UNO Q (REST API over Wi-Fi)
   ↕                              ↕
Riverpod State Mgmt          Sensing + LLM + Actuators
```

**Communication:** HTTP REST polling (2s status, 3s events, 3s ping) with 3s timeout.

**API Endpoints:**
| Method | Path | Description |
|--------|------|-------------|
| GET | `/status` | Full house state (rooms, devices, aura_state) |
| GET | `/events?since=` | Recent events list |
| POST | `/command` | Send device action `{ action: "light_toggle" }` |
| GET | `/ping` | Connectivity check |

## Getting Started

### Prerequisites

- Flutter SDK 3.44+
- Android SDK (API 34+)
- Arduino UNO Q with AURA HomeOS firmware, **or** the mock server for testing

### Build & Run

```bash
# Get dependencies
flutter pub get

# Run in debug mode
flutter run

# Build release APK (split per ABI)
flutter build apk --release --split-per-abi
```

APKs will be at `build/app/outputs/flutter-apk/`:
- `app-arm64-v8a-release.apk` — Modern Android phones
- `app-armeabi-v7a-release.apk` — Older 32-bit devices
- `app-x86_64-release.apk` — Emulators / x86 devices
- `app-x86-release.apk` — Legacy x86

### Mock Server (for testing without hardware)

```bash
dart run mock_server.dart
```

Then in the app, tap the gear icon and set the board URL to your machine's IP:
```
http://<your-machine-ip>:8080
```

### Project Structure

```
lib/
├── main.dart                    # App entry, floating pill navbar, navigation
├── theme/
│   └── aura_theme.dart          # Color tokens, Material3 dark theme
├── models/
│   ├── house_status.dart        # HouseStatus, RoomStatus, DeviceState, AuraState
│   ├── aura_event.dart          # Event types with display formatting
│   └── device_action.dart       # Command enum with API keys
├── services/
│   ├── aura_api_client.dart     # HTTP client (3s timeout, nullable returns)
│   ├── notification_service.dart # Local push notifications
│   └── settings_service.dart    # SharedPreferences wrapper
├── providers/
│   └── house_status_provider.dart # Riverpod state + polling infrastructure
├── screens/
│   ├── home_screen.dart         # Occupancy, temp, devices, latest event, gas alert
│   ├── activity_screen.dart     # Reverse-chronological event list
│   ├── devices_screen.dart      # Device cards with toggle switches
│   └── settings_sheet.dart      # Bottom sheet with Wi-Fi/board/AI status
└── widgets/
    ├── glass_card.dart          # BackdropFilter glass effect card
    ├── toggle_switch.dart       # Custom animated toggle
    ├── offline_banner.dart      # Yellow persistent offline banner
    ├── gas_alert_banner.dart    # Red pulsing gas alert
    ├── aura_state_pill.dart     # AURA status indicator with pulse
    ├── device_quick_tile.dart   # Compact device tile for home
    └── event_card.dart          # Chat-bubble / alert / action event cards
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| UI Framework | Flutter 3.44 (Material3, dark mode) |
| State Management | Riverpod 2.6 (StateNotifier pattern) |
| HTTP Client | Dio 5.x (3s timeout) |
| Icons | Lucide Icons (lucide_icons_flutter) |
| Notifications | flutter_local_notifications 22.x |
| Storage | SharedPreferences |

## Testing

```bash
flutter test
```

39 unit tests covering models, API client, event formatting, and app smoke tests.

## APK Sizes

| Variant | Size |
|---------|------|
| arm64-v8a (release) | ~19 MB |
| armeabi-v7a (release) | ~16 MB |
| x86_64 (release) | ~20 MB |
| x86 (release) | ~3.4 MB |
| Universal (release) | ~48 MB |

## License

MIT

## Acknowledgments

Built for the **Arduino Physical AI Challenge India 2026**.
