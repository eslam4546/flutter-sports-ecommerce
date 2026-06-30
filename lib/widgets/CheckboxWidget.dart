// lib/widgets/CustomCheckboxWidget.dart
import 'package:flutter/material.dart';
import '../core/theme/AppColors.dart';

class CustomCheckboxWidget extends StatefulWidget {
  final String text;

  // خلينا الـ Constructor هنا const عشان ما يضربش معاك إيرور في سطر 97
  const CustomCheckboxWidget({Key? key, required this.text}) : super(key: key);

  @override
  State<CustomCheckboxWidget> createState() => _CustomCheckboxWidgetState();
}

class _CustomCheckboxWidgetState extends State<CustomCheckboxWidget> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isChecked = !_isChecked;
            });
          },
          child: Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: _isChecked ? AppColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: _isChecked ? AppColors.primaryColor : AppColors.textGrey,
                width: 2,
              ),
            ),
            child: _isChecked
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            widget.text,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textDark,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}