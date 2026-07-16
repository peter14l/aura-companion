import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../theme/aura_theme.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16, topInset + 10, 16, 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AuraColors.warningAmber.withValues(alpha: 0.9),
            AuraColors.warningAmber.withValues(alpha: 0.7),
          ],
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.wifiOff,
            size: 14,
            color: AuraColors.surfaceContainerLowest,
          ),
          SizedBox(width: 8),
          Text(
            'AURA is offline — check Wi-Fi / power',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AuraColors.surfaceContainerLowest,
            ),
          ),
        ],
      ),
    );
  }
}
