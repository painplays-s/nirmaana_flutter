import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../utils/colors.dart';

class ScreenTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const ScreenTitle({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //SizedBox(height: Responsive.height(40)),
        Icon(icon, size: Responsive.height(100), color: AppColors.textLight),
        SizedBox(height: Responsive.height(20)),
        Text(
          title,
          style: TextStyle(
            fontSize: Responsive.safeFontSize(48),
            fontWeight: FontWeight.bold,
            color: AppColors.textLight,
          ),
        ),
        SizedBox(height: Responsive.height(10)),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: Responsive.safeFontSize(18),
            color: AppColors.accent,
          ),
        ),
      ],
    );
  }
}
