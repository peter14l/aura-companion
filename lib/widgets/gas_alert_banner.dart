import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';

class GasAlertBanner extends StatelessWidget {
  const GasAlertBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(24, 8, 24, 0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AuraColors.errorContainer.withValues(alpha: 0.9),
            AuraColors.criticalRed.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AuraColors.error.withValues(alpha: 0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AuraColors.criticalRed.withValues(alpha: 0.3),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AuraColors.error.withValues(alpha: 0.2),
            ),
            child: const Icon(
              LucideIcons.flame,
              size: 18,
              color: AuraColors.error,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gas Detected',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AuraColors.onErrorContainer,
                  ),
                ),
                Text(
                  'Check the kitchen immediately',
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.05,
                    color: AuraColors.onErrorContainer,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            LucideIcons.alertTriangle,
            size: 18,
            color: AuraColors.error.withValues(alpha: 0.8),
          ),
        ],
      ),
    );
  }
}
