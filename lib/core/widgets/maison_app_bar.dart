import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MaisonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String staffName;
  final String staffRole;

  const MaisonAppBar({
    super.key,
    this.staffName = '',
    this.staffRole = '',
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.darkPrimary,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'MAISON',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 18,
              letterSpacing: 1.5,
              color: Colors.white,
            ),
          ),
          if (staffName.isNotEmpty || staffRole.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  staffName,
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
                if (staffRole.isNotEmpty)
                  Text(
                    staffRole,
                    style: const TextStyle(fontSize: 10, color: AppColors.accentGold),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}