import 'package:flutter/material.dart';
import '../../core/core.dart';

/// Placeholder — الإحصائيات screen.
/// Replace the body with the real Figma design when ready.
class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'الإحصائيات\nقريباً',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.sectionLabel,
            fontFamily: 'Cairo',
          ),
        ),
      ),
    );
  }
}
