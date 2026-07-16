import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';
import '../models/aura_event.dart';
import 'glass_card.dart';

class EventCard extends StatelessWidget {
  final AuraEvent event;

  const EventCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    switch (event.type) {
      case 'voice_command':
        return _buildVoiceCommand();
      case 'sensor_alert':
        return _buildSensorAlert();
      case 'auto_action':
        return _buildAutoAction();
      case 'manual_override':
        return _buildManualOverride();
      default:
        return _buildSystem();
    }
  }

  Widget _buildVoiceCommand() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AuraColors.primaryContainer.withValues(alpha: 0.12),
              ),
              child: const Icon(
                LucideIcons.mic,
                size: 14,
                color: AuraColors.primaryContainer,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                event.heard ?? '',
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AuraColors.onSurface,
                ),
              ),
            ),
          ],
        ),
        if (event.reply != null) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AuraColors.secondary.withValues(alpha: 0.12),
                ),
                child: const Icon(
                  LucideIcons.volume2,
                  size: 14,
                  color: AuraColors.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  event.reply!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AuraColors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
        if (event.actions != null && event.actions!.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: event.actions!
                .map((a) => _buildActionChip(a))
                .toList(),
          ),
        ],
        const SizedBox(height: 8),
        _buildTimestamp(),
      ],
    );
  }

  Widget _buildSensorAlert() {
    final isCritical = event.severity == 'critical';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isCritical
            ? AuraColors.errorContainer.withValues(alpha: 0.15)
            : AuraColors.warningAmber.withValues(alpha: 0.1),
        border: Border.all(
          color: isCritical
              ? AuraColors.error.withValues(alpha: 0.3)
              : AuraColors.warningAmber.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCritical
                  ? AuraColors.error.withValues(alpha: 0.15)
                  : AuraColors.warningAmber.withValues(alpha: 0.15),
            ),
            child: Icon(
              isCritical
                  ? LucideIcons.flame
                  : LucideIcons.alertTriangle,
              size: 16,
              color: isCritical ? AuraColors.error : AuraColors.warningAmber,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.displayTitle,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isCritical
                        ? AuraColors.error
                        : AuraColors.warningAmber,
                  ),
                ),
                if (event.displaySubtitle != null)
                  Text(
                    event.displaySubtitle!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AuraColors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoAction() {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AuraColors.onSurfaceVariant.withValues(alpha: 0.1),
          ),
          child: const Icon(
            LucideIcons.refreshCw,
            size: 14,
            color: AuraColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.displayTitle,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AuraColors.onSurface,
                ),
              ),
              if (event.displaySubtitle != null)
                Text(
                  event.displaySubtitle!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AuraColors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        _buildTimestamp(),
      ],
    );
  }

  Widget _buildManualOverride() {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AuraColors.primary.withValues(alpha: 0.12),
          ),
          child: const Icon(
            LucideIcons.smartphone,
            size: 14,
            color: AuraColors.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.displayTitle,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AuraColors.onSurface,
                ),
              ),
              if (event.displaySubtitle != null)
                Text(
                  event.displaySubtitle!,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: AuraColors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        _buildTimestamp(),
      ],
    );
  }

  Widget _buildSystem() {
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AuraColors.primaryContainer.withValues(alpha: 0.1),
          ),
          child: const Icon(
            LucideIcons.info,
            size: 14,
            color: AuraColors.primaryContainer,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            event.displayTitle,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AuraColors.onSurface,
            ),
          ),
        ),
        _buildTimestamp(),
      ],
    );
  }

  Widget _buildActionChip(String action) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AuraColors.surfaceContainerHighest.withValues(alpha: 0.4),
      ),
      child: Text(
        action.replaceAll('_', ' '),
        style: const TextStyle(
          fontFamily: 'Geist',
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.05,
          color: AuraColors.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _buildTimestamp() {
    final diff = DateTime.now().difference(event.timestamp);
    String timeText;
    if (diff.inSeconds < 60) {
      timeText = 'Just now';
    } else if (diff.inMinutes < 60) {
      timeText = '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      timeText = '${diff.inHours}h ago';
    } else {
      timeText = '${diff.inDays}d ago';
    }

    return Text(
      timeText,
      style: TextStyle(
        fontFamily: 'Geist',
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.05,
        color: AuraColors.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    );
  }
}
