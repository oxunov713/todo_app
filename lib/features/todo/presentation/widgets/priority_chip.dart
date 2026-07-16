import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/todo_entity.dart';

class PriorityChip extends StatelessWidget {
  final TodoPriority priority;
  final bool selected;
  final VoidCallback? onTap;

  const PriorityChip({
    super.key,
    required this.priority,
    this.selected = true,
    this.onTap,
  });

  ({Color bg, Color fg, String label}) get _style {
    switch (priority) {
      case TodoPriority.low:
        return (bg: AppColors.greenBg, fg: AppColors.green, label: 'Past');
      case TodoPriority.medium:
        return (bg: AppColors.yellowBg, fg: AppColors.yellow, label: 'O\'rta');
      case TodoPriority.high:
        return (bg: AppColors.redBg, fg: AppColors.red, label: 'Yuqori');
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _style;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 150),
        opacity: selected ? 1 : 0.45,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: style.bg,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            style.label,
            style: TextStyle(
              color: style.fg,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
