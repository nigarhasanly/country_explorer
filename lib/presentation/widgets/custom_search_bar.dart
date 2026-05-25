
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import 'glass_card.dart';

class CustomSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSortPressed;
  final VoidCallback? onComparePressed;

  const CustomSearchBar({
    super.key,
    this.onChanged,
    this.onSortPressed,
    this.onComparePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        
        Expanded(
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            borderRadius: 16,
            child: TextField(
              onChanged: onChanged,
              style: const TextStyle(color: AppColors.textPrimary),
              decoration: const InputDecoration(
                icon: Icon(Icons.search_rounded, color: AppColors.textSecondary),
                hintText: 'Countries or capitals...',
                hintStyle: TextStyle(color: AppColors.textSecondary),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        
        
        IconButton(
          onPressed: onSortPressed,
          icon: const GlassCard(
            padding: EdgeInsets.all(12),
            borderRadius: 12,
            child: Icon(Icons.sort_by_alpha_rounded, color: AppColors.accentNeonBlue, size: 20),
          ),
        ),

        
        IconButton(
          onPressed: onComparePressed,
          icon: const GlassCard(
            padding: EdgeInsets.all(12),
            borderRadius: 12,
            child: Icon(Icons.compare_arrows_rounded, color: AppColors.accentNeonPurple, size: 20),
          ),
        ),
      ],
    );
  }
}