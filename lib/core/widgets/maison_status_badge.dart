import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum MaisonBadgeType { neutral, success, warning, danger }

class MaisonStatusBadge extends StatelessWidget {
  final String text;
  final MaisonBadgeType type;

  const MaisonStatusBadge({
    super.key,
    required this.text,
    this.type = MaisonBadgeType.neutral,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    switch (type) {
      case MaisonBadgeType.success:
        bg = AppColors.badgeSuccessBg;
        fg = AppColors.badgeSuccessText;
        break;
      case MaisonBadgeType.warning:
        bg = AppColors.badgeWarningBg;
        fg = AppColors.badgeWarningText;
        break;
      case MaisonBadgeType.danger:
        bg = AppColors.badgeDangerBg;
        fg = AppColors.badgeDangerText;
        break;
      case MaisonBadgeType.neutral:
        bg = AppColors.surfaceCard;
        fg = AppColors.darkText;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: fg),
      ),
    );
  }
}