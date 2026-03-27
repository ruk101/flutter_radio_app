import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class RadioLogo extends StatelessWidget {
  const RadioLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 260,
      child: Image.asset(
        'assets/images/logo.jpeg',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Text(
              'Logo not found\nassets/images/logo.jpeg',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.maroon.withOpacity(0.6),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        },
      ),
    );
  }
}
