import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';
import '../models/house_status.dart';
import '../models/aura_event.dart';
import '../models/device_action.dart';
import '../providers/house_status_provider.dart';
import '../widgets/gas_alert_banner.dart';
import '../widgets/aura_state_pill.dart';
import '../widgets/device_quick_tile.dart';
import '../widgets/event_card.dart';
import '../widgets/glass_card.dart';
import 'settings_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(houseStatusProvider);
    final events = ref.watch(eventsProvider);

    return Scaffold(
      backgroundColor: AuraColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  _buildGasAlert(status),
                  _buildHeader(context, ref, status),
                  const SizedBox(height: 24),
                  _buildOccupancyCard(status),
                  const SizedBox(height: 16),
                  _buildInfoRow(status),
                  const SizedBox(height: 24),
                  _buildDeviceSection(context, ref, status),
                  const SizedBox(height: 24),
                  _buildLatestEvent(ref, events),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGasAlert(HouseStatus status) {
    if (!status.room.gasAlert) return const SizedBox.shrink();
    return const GasAlertBanner();
  }

  Widget _buildHeader(
      BuildContext context, WidgetRef ref, HouseStatus status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getGreeting(),
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AuraColors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: status.connected
                          ? AuraColors.successGreen
                          : AuraColors.error,
                      boxShadow: [
                        BoxShadow(
                          color: (status.connected
                                  ? AuraColors.successGreen
                                  : AuraColors.error)
                              .withValues(alpha: 0.6),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    status.connected ? 'System Active' : 'AURA Offline',
                    style: TextStyle(
                      fontFamily: 'Geist',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.05,
                      color: status.connected
                          ? AuraColors.onSurfaceVariant
                          : AuraColors.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          const AuraStateIndicator(),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () => _showSettings(context),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AuraColors.surfaceContainerHighest.withValues(alpha: 0.3),
                border: Border.all(
                  color: AuraColors.glassBorder,
                  width: 1,
                ),
              ),
              child: const Icon(
                LucideIcons.settings,
                size: 18,
                color: AuraColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOccupancyCard(HouseStatus status) {
    final isOccupied = status.room.occupied;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GlassCard(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: isOccupied
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AuraColors.primaryContainer.withValues(alpha: 0.08),
                      AuraColors.primaryContainer.withValues(alpha: 0.02),
                    ],
                  )
                : null,
          ),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AuraColors.primaryContainer.withValues(alpha: 0.12),
                  boxShadow: isOccupied
                      ? [
                          BoxShadow(
                            color:
                                AuraColors.primaryContainer.withValues(alpha: 0.2),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  isOccupied ? LucideIcons.user : LucideIcons.userX,
                  size: 24,
                  color: AuraColors.primaryContainer,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isOccupied ? "Someone's home" : 'Room is empty',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: isOccupied
                      ? AuraColors.onSurface
                      : AuraColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isOccupied
                          ? AuraColors.successGreen
                          : AuraColors.outline,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isOccupied ? 'Occupied' : 'No motion detected',
                    style: const TextStyle(
                      fontFamily: 'Geist',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.05,
                      color: AuraColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(HouseStatus status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AuraColors.primaryContainer.withValues(alpha: 0.1),
                    ),
                    child: const Icon(
                      LucideIcons.thermometer,
                      size: 20,
                      color: AuraColors.primaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        status.room.temperatureC != null
                            ? '${status.room.temperatureC!.toStringAsFixed(1)}°C'
                            : '--°C',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AuraColors.onSurface,
                        ),
                      ),
                      const Text(
                        'Temperature',
                        style: TextStyle(
                          fontFamily: 'Geist',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.05,
                          color: AuraColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: status.room.gasAlert
                          ? AuraColors.errorContainer.withValues(alpha: 0.2)
                          : AuraColors.successGreen.withValues(alpha: 0.1),
                    ),
                    child: Icon(
                      LucideIcons.wind,
                      size: 20,
                      color: status.room.gasAlert
                          ? AuraColors.error
                          : AuraColors.successGreen,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        status.room.gasAlert ? 'Alert' : 'Safe',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: status.room.gasAlert
                              ? AuraColors.error
                              : AuraColors.successGreen,
                        ),
                      ),
                      const Text(
                        'Air Quality',
                        style: TextStyle(
                          fontFamily: 'Geist',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.05,
                          color: AuraColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceSection(
      BuildContext context, WidgetRef ref, HouseStatus status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'QUICK CONTROLS',
            style: TextStyle(
              fontFamily: 'Geist',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.05,
              color: AuraColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DeviceQuickTile(
                  icon: LucideIcons.lightbulb,
                  label: 'Light',
                  isActive: status.devices.light.on,
                  source: status.devices.light.source,
                  onTap: () => _sendCommand(ref, 'light_toggle'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DeviceQuickTile(
                  icon: LucideIcons.fan,
                  label: 'Fan',
                  isActive: status.devices.fan.on,
                  source: status.devices.fan.source,
                  onTap: () => _sendCommand(ref, 'fan_toggle'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DeviceQuickTile(
                  icon: status.devices.door.on
                      ? LucideIcons.lock
                      : LucideIcons.unlock,
                  label: 'Door',
                  isActive: status.devices.door.on,
                  source: status.devices.door.source,
                  onTap: () => _sendCommand(ref, 'door_toggle'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLatestEvent(WidgetRef ref, List<AuraEvent> events) {
    if (events.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Column(
              children: [
                Icon(
                  LucideIcons.messageCircle,
                  size: 32,
                  color: AuraColors.onSurfaceVariant.withValues(alpha: 0.4),
                ),
                const SizedBox(height: 12),
                const Text(
                  'No activity yet',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AuraColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Say 'AURA' to get started",
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.05,
                    color: AuraColors.onSurfaceVariant.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final latest = events.last;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'RECENT ACTIVITY',
            style: TextStyle(
              fontFamily: 'Geist',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.05,
              color: AuraColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          EventCard(event: latest),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  void _sendCommand(WidgetRef ref, String action) async {
    final client = ref.read(apiClientProvider);
    final actionEnum = DeviceAction.fromString(action);
    await client.sendCommand(actionEnum);
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const SettingsSheet(),
    );
  }
}
