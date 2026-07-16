import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/aura_theme.dart';
import '../models/house_status.dart';
import '../providers/house_status_provider.dart';

class AuraStateIndicator extends ConsumerWidget {
  const AuraStateIndicator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(houseStatusProvider);
    final state = status.auraState;

    final color = _getColor(state);
    final label = _getLabel(state);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PulsingDot(color: color, isActive: state != AuraState.idle),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Geist',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.05,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Color _getColor(AuraState state) {
    switch (state) {
      case AuraState.idle:
        return AuraColors.outline;
      case AuraState.listening:
        return AuraColors.primary;
      case AuraState.thinking:
        return const Color(0xFFA78BFA);
      case AuraState.speaking:
        return AuraColors.successGreen;
    }
  }

  String _getLabel(AuraState state) {
    switch (state) {
      case AuraState.idle:
        return 'Idle';
      case AuraState.listening:
        return 'Listening';
      case AuraState.thinking:
        return 'Thinking';
      case AuraState.speaking:
        return 'Speaking';
    }
  }
}

class _PulsingDot extends StatefulWidget {
  final Color color;
  final bool isActive;

  const _PulsingDot({required this.color, required this.isActive});

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.isActive) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(_PulsingDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isActive && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.color,
            boxShadow: widget.isActive
                ? [
                    BoxShadow(
                      color: widget.color.withValues(
                        alpha: 0.3 + (_controller.value * 0.4),
                      ),
                      blurRadius: 4 + (_controller.value * 4),
                      spreadRadius: _controller.value * 2,
                    ),
                  ]
                : null,
          ),
        );
      },
    );
  }
}
