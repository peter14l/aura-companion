import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';
import '../widgets/toggle_switch.dart';

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AuraColors.surfaceContainer,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AuraColors.glassBorder,
          width: 1,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AuraColors.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Settings',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AuraColors.onSurface,
              ),
            ),
            const SizedBox(height: 24),
            _buildSettingsItem(
              icon: LucideIcons.wifi,
              iconColor: AuraColors.primary,
              title: 'WiFi Connection',
              subtitle: 'Connected to local network',
            ),
            _buildSettingsItem(
              icon: LucideIcons.cpu,
              iconColor: AuraColors.secondary,
              title: 'Board Connection',
              subtitle: 'AURA UNO Q',
            ),
            _buildSettingsItem(
              icon: LucideIcons.brain,
              iconColor: AuraColors.primaryContainer,
              title: 'AI Engine',
              subtitle: 'Groq LLM · Online',
            ),
            _buildSettingsItem(
              icon: LucideIcons.bell,
              iconColor: AuraColors.error,
              title: 'Notifications',
              subtitle: 'All alerts enabled',
              trailing: ToggleSwitch(
                value: true,
                onChanged: () {},
                activeColor: AuraColors.primaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: AuraColors.glassBorder, height: 1),
            const SizedBox(height: 16),
            _buildSettingsItem(
              icon: LucideIcons.info,
              iconColor: AuraColors.tertiary,
              title: 'About',
              subtitle: 'AURA Companion v1.0.0',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: iconColor.withValues(alpha: 0.1),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: AuraColors.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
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
          if (trailing != null)
            trailing
          else
            Icon(
              LucideIcons.chevronRight,
              size: 18,
              color: AuraColors.onSurfaceVariant.withValues(alpha: 0.4),
            ),
        ],
      ),
    );
  }
}
