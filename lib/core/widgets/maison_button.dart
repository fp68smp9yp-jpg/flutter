import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum MaisonButtonVariant { gold, dark }

class MaisonButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final MaisonButtonVariant variant;

  const MaisonButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = MaisonButtonVariant.gold,
  });

  @override
  Widget build(BuildContext context) {
    final isGold = variant == MaisonButtonVariant.gold;
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isGold ? AppColors.accentGold : AppColors.darkPrimary,
          foregroundColor: isGold ? AppColors.darkPrimary : Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}