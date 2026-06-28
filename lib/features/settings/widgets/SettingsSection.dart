// lib/features/settings/widgets/SettingsSection.dart
import 'package:flutter/material.dart';
import '../../../core/theme/AppColors.dart';

class SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const SettingsSection({
    Key? key,
    required this.title,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
              letterSpacing: 1.2,
            ),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            color: AppColors.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.dividerColor.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.05),
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(

            children: _buildItemsWithDividers(),
          ),
        ),
      ],
    );
  }


  List<Widget> _buildItemsWithDividers() {
    List<Widget> result = [];
    for (int i = 0; i < items.length; i++) {
      result.add(items[i]);
      if (i < items.length - 1) {
        result.add(
          Divider(
            color: AppColors.dividerColor.withOpacity(0.5),
            height: 1,
            thickness: 1,
            indent: 50,
            endIndent: 16,
          ),
        );
      }
    }
    return result;
  }
}