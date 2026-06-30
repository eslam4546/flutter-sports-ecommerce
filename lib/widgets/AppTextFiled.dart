// lib/widgets/App_text_filed.dart
import 'package:flutter/material.dart';
import '../core/theme/AppColors.dart';

class App_text_filed extends StatelessWidget {
  final IconData icon;
  final String hint;

  const App_text_filed({Key? key, required this.icon, required this.hint}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // التحقق إذا كان الحقل مخصص لكلمة المرور لإخفاء النص
    bool isPassword = hint.contains('•') || hint.toLowerCase().contains('password');

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.dividerColor),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(icon, color: AppColors.textGrey, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              obscureText: isPassword,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}