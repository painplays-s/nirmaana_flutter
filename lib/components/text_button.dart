import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../utils/colors.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Alignment alignment;

  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.alignment = Alignment.centerRight, // default to right
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: Responsive.safeFontSize(18),
          ),
        ),
      ),
    );
  }
}
