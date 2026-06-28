// lib/features/profile/widgets/ProfileMenuTile.dart
import 'package:flutter/material.dart';
import '../../../core/theme/AppColors.dart';

class ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool showDivider;

  const ProfileMenuTile({
    Key? key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    this.showDivider = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                children: [

                  Icon(
                    icon,
                    color: isDestructive ? Colors.red : AppColors.textGrey,
                    size: 24,
                  ),
                  const SizedBox(width: 16),

                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDestructive ? Colors.red : AppColors.textDark,
                      ),
                    ),
                  ),

                  if (!isDestructive)
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.textGrey,
                      size: 16,
                    ),
                ],
              ),
            ),

            if (showDivider)
              Divider(
                color: AppColors.dividerColor.withOpacity(0.5),
                height: 1,
                thickness: 1,
              ),
          ],
        ),
      ),
    );
  }
}