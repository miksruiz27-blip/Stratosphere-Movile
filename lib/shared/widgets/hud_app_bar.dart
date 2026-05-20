import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';

class HudAppBar extends StatelessWidget {
  final VoidCallback? onMenuTap;
  final Widget? trailing;

  const HudAppBar({super.key, this.onMenuTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    Widget? trailingWidget = trailing;
    if (trailingWidget == null && onMenuTap != null) {
      trailingWidget = GestureDetector(
        onTap: onMenuTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          child: const Icon(Icons.menu, color: AppColors.labelPrimary, size: 22),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.hudRedBright,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'STRATOSPHERE',
                style: AppTypography.xs.copyWith(
                  color: AppColors.labelPrimary,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          if (trailingWidget != null) trailingWidget,
        ],
      ),
    );
  }
}
