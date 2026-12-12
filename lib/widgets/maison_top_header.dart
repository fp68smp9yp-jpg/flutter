import 'package:flutter/material.dart';
import '../core/theme/maison_theme.dart';
import '../models/auth_models.dart';

class MaisonTopHeader extends StatelessWidget {
  final StaffUser? user;

  const MaisonTopHeader({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    final fullName = (user?.fullName.isNotEmpty == true)
        ? user!.fullName
        : 'Загрузка...';
    final roleLabel = (user?.roleLabel.isNotEmpty == true)
        ? user!.roleLabel
        : '';

    return Container(
      width: double.infinity,
      color: MaisonColors.darkSurface,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'MAISON',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              letterSpacing: 1.4,
              fontFamily: 'Georgia',
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                fullName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (roleLabel.isNotEmpty)
                Text(
                  roleLabel,
                  style: const TextStyle(
                    color: MaisonColors.goldAccent,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}