import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.check_rounded,
              size: 34,
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 16),
          const Text('Hozircha vazifalar yo\'q', style: AppTextStyles.itemTitle),
          const SizedBox(height: 6),
          Text(
            'Yangi vazifa qo\'shish uchun + tugmasini bosing',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
