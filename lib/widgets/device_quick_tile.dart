import 'package:flutter/material.dart';
import '../theme/aura_theme.dart';

class DeviceQuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final String source;
  final VoidCallback onTap;

  const DeviceQuickTile({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.source,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AuraColors.glassBackground,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive
                ? AuraColors.primaryContainer.withValues(alpha: 0.3)
                : AuraColors.glassBorder,
            width: 1,
          ),
          boxShadow: [
            if (isActive)
              BoxShadow(
                color: AuraColors.primaryContainer.withValues(alpha: 0.08),
                blurRadius: 12,
                spreadRadius: -2,
              ),
          ],
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? AuraColors.primaryContainer.withValues(alpha: 0.12)
                    : AuraColors.surfaceContainerHighest.withValues(alpha: 0.2),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isActive
                    ? AuraColors.primaryContainer
                    : AuraColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? AuraColors.onSurface
                    : AuraColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? AuraColors.primaryContainer
                        : AuraColors.outline,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  isActive ? 'On' : 'Off',
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.05,
                    color: isActive
                        ? AuraColors.primaryContainer
                        : AuraColors.onSurfaceVariant.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
