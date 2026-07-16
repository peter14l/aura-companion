import 'package:flutter/material.dart';
import '../theme/aura_theme.dart';

class ToggleSwitch extends StatelessWidget {
  final bool value;
  final VoidCallback? onChanged;
  final Color activeColor;

  const ToggleSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor = AuraColors.primaryContainer,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onChanged,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: 52,
        height: 32,
        decoration: BoxDecoration(
          color: value
              ? activeColor.withValues(alpha: 0.9)
              : AuraColors.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: value
                ? activeColor.withValues(alpha: 0.3)
                : AuraColors.glassBorder,
            width: 1,
          ),
          boxShadow: value
              ? [
                  BoxShadow(
                    color: activeColor.withValues(alpha: 0.3),
                    blurRadius: 12,
                    spreadRadius: -2,
                  ),
                ]
              : null,
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 24,
            height: 24,
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: value
                  ? Colors.white
                  : AuraColors.onSurfaceVariant.withValues(alpha: 0.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
