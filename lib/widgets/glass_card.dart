import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/aura_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool isActive;
  final Color? activeBorderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.isActive = false,
    this.activeBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AuraColors.glassBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isActive
              ? (activeBorderColor ?? AuraColors.primaryContainer)
                  .withValues(alpha: 0.3)
              : AuraColors.glassBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
          if (isActive)
            BoxShadow(
              color: (activeBorderColor ?? AuraColors.primaryContainer)
                  .withValues(alpha: 0.1),
              blurRadius: 20,
              spreadRadius: -2,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: padding != null
              ? Padding(padding: padding!, child: child)
              : child,
        ),
      ),
    );
  }
}
