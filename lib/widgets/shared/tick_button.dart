import 'package:flutter/material.dart';
import '../../config/theme.dart';
import '../../models/tick.dart';

class TickButton extends StatelessWidget {
  final TickType? currentTick;
  final void Function(TickType type) onTick;

  const TickButton({super.key, this.currentTick, required this.onTick});

  @override
  Widget build(BuildContext context) {
    if (currentTick != null) {
      return _TickedButton(tickType: currentTick!, onTick: onTick);
    }
    return _UntickedButton(onTick: onTick);
  }
}

class _UntickedButton extends StatelessWidget {
  final void Function(TickType) onTick;
  const _UntickedButton({required this.onTick});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _TickChip(label: 'Flash', color: const Color(0xFFFFB800), onTap: () => onTick(TickType.flash)),
        const SizedBox(width: 8),
        _TickChip(label: 'Send', color: AppTheme.primaryLight, onTap: () => onTick(TickType.send)),
      ],
    );
  }
}

class _TickedButton extends StatelessWidget {
  final TickType tickType;
  final void Function(TickType) onTick;
  const _TickedButton({required this.tickType, required this.onTick});

  @override
  Widget build(BuildContext context) {
    final label = tickType == TickType.flash ? 'Flashed!' : tickType == TickType.send ? 'Sent!' : 'Repeated';
    final color = tickType == TickType.flash ? const Color(0xFFFFB800) : AppTheme.primaryLight;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: color, size: 16),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _TickChip(label: 'Repeat', color: AppTheme.onSurface, onTap: () => onTick(TickType.repeat)),
      ],
    );
  }
}

class _TickChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _TickChip({required this.label, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
      ),
    );
  }
}
