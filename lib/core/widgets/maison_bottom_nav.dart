import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MaisonBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MaisonBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.darkPrimary,
      selectedItemColor: AppColors.accentGold,
      unselectedItemColor: Colors.white60,
      selectedFontSize: 11,
      unselectedFontSize: 11,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.wb_sunny_outlined, size: 20),
          label: 'Смена',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today_outlined, size: 20),
          label: 'Бронирования',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_outlined, size: 20),
          label: 'План зала',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long_outlined, size: 20),
          label: 'Заказы',
        ),
      ],
    );
  }
}