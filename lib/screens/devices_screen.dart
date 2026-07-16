import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';
import '../models/device_action.dart';
import '../providers/house_status_provider.dart';
import '../widgets/glass_card.dart';
import '../widgets/toggle_switch.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(houseStatusProvider);
    final isConnected = ref.watch(isConnectedProvider);

    return Scaffold(
      backgroundColor: AuraColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AMBIENT INTELLIGENCE',
                      style: TextStyle(
                        fontFamily: 'Geist',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.05,
                        color: AuraColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Device Controls',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: AuraColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList.separated(
                itemCount: 3,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  switch (index) {
                    case 0:
                      return _DeviceCard(
                        icon: LucideIcons.lightbulb,
                        label: 'Main Lights',
                        isActive: status.devices.light.on,
                        isOnline: isConnected,
                        activeColor: AuraColors.primaryContainer,
                        source: status.devices.light.source,
                        lastChanged: status.devices.light.lastChanged,
                        onToggle: () => _sendCommand(ref, 'light_toggle'),
                      );
                    case 1:
                      return _DeviceCard(
                        icon: LucideIcons.fan,
                        label: 'Ventilation',
                        isActive: status.devices.fan.on,
                        isOnline: isConnected,
                        activeColor: AuraColors.secondary,
                        source: status.devices.fan.source,
                        lastChanged: status.devices.fan.lastChanged,
                        onToggle: () => _sendCommand(ref, 'fan_toggle'),
                      );
                    case 2:
                      return _DoorCard(
                        isLocked: status.devices.door.on,
                        isOnline: isConnected,
                        source: status.devices.door.source,
                        lastChanged: status.devices.door.lastChanged,
                        onToggle: () => _sendCommand(ref, 'door_toggle'),
                      );
                    default:
                      return const SizedBox.shrink();
                  }
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  void _sendCommand(WidgetRef ref, String action) async {
    final client = ref.read(apiClientProvider);
    await client.sendCommand(
      DeviceAction.fromString(action),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isOnline;
  final Color activeColor;
  final String source;
  final DateTime? lastChanged;
  final VoidCallback onToggle;

  const _DeviceCard({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isOnline,
    required this.activeColor,
    required this.source,
    this.lastChanged,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final lastChangedText = _formatLastChanged(lastChanged);

    return GlassCard(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: isActive
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    activeColor.withValues(alpha: 0.1),
                    activeColor.withValues(alpha: 0.02),
                  ],
                )
              : null,
          border: isActive
              ? Border.all(
                  color: activeColor.withValues(alpha: 0.3),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: isActive
                        ? activeColor.withValues(alpha: 0.15)
                        : AuraColors.surfaceContainerHighest
                            .withValues(alpha: 0.2),
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: isActive ? activeColor : AuraColors.onSurfaceVariant,
                  ),
                ),
                ToggleSwitch(
                  value: isActive,
                  onChanged: isOnline ? onToggle : null,
                  activeColor: activeColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AuraColors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? activeColor : AuraColors.outline,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  isActive ? 'On · $source' : 'Off',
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
            if (lastChangedText != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AuraColors.surfaceContainerLowest.withValues(alpha: 0.5),
                  border: Border.all(
                    color: AuraColors.glassBorder,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.clock,
                      size: 14,
                      color: AuraColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      lastChangedText,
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
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? _formatLastChanged(DateTime? dateTime) {
    if (dateTime == null) return null;
    final diff = DateTime.now().difference(dateTime);
    if (diff.inSeconds < 60) return 'Last active: just now';
    if (diff.inMinutes < 60) return 'Last active: ${diff.inMinutes}m ago';
    if (diff.inHours < 24) return 'Last active: ${diff.inHours}h ago';
    return 'Last active: ${diff.inDays}d ago';
  }
}

class _DoorCard extends StatelessWidget {
  final bool isLocked;
  final bool isOnline;
  final String source;
  final DateTime? lastChanged;
  final VoidCallback onToggle;

  const _DoorCard({
    required this.isLocked,
    required this.isOnline,
    required this.source,
    this.lastChanged,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final lastChangedText = _formatLastChanged(lastChanged);

    return GlassCard(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: isLocked
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AuraColors.successGreen.withValues(alpha: 0.08),
                    AuraColors.successGreen.withValues(alpha: 0.02),
                  ],
                )
              : null,
          border: isLocked
              ? Border.all(
                  color: AuraColors.successGreen.withValues(alpha: 0.3),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: isLocked
                        ? AuraColors.successGreen.withValues(alpha: 0.15)
                        : AuraColors.warningAmber.withValues(alpha: 0.15),
                  ),
                  child: Icon(
                    isLocked ? LucideIcons.lock : LucideIcons.unlock,
                    size: 24,
                    color: isLocked
                        ? AuraColors.successGreen
                        : AuraColors.warningAmber,
                  ),
                ),
                GestureDetector(
                  onTap: isOnline ? onToggle : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: isLocked
                          ? AuraColors.warningAmber.withValues(alpha: 0.15)
                          : AuraColors.successGreen.withValues(alpha: 0.15),
                      border: Border.all(
                        color: isLocked
                            ? AuraColors.warningAmber.withValues(alpha: 0.3)
                            : AuraColors.successGreen.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      isLocked ? 'UNLOCK' : 'LOCK',
                      style: TextStyle(
                        fontFamily: 'Geist',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.05,
                        color: isLocked
                            ? AuraColors.warningAmber
                            : AuraColors.successGreen,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Smart Lock',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AuraColors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isLocked
                        ? AuraColors.successGreen
                        : AuraColors.warningAmber,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  isLocked
                      ? 'Secure · Locked'
                      : 'Unlocked · $source',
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
            if (lastChangedText != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AuraColors.surfaceContainerLowest.withValues(alpha: 0.5),
                  border: Border.all(
                    color: AuraColors.glassBorder,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.clock,
                      size: 14,
                      color: AuraColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      lastChangedText,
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
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? _formatLastChanged(DateTime? dateTime) {
    if (dateTime == null) return null;
    final diff = DateTime.now().difference(dateTime);
    if (diff.inSeconds < 60) return 'Last active: just now';
    if (diff.inMinutes < 60) return 'Last active: ${diff.inMinutes}m ago';
    if (diff.inHours < 24) return 'Last active: ${diff.inHours}h ago';
    return 'Last active: ${diff.inDays}d ago';
  }
}
