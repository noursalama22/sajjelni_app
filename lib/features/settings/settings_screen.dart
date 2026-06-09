import 'package:flutter/material.dart';
import '../../core/core.dart';

/// Placeholder — الإعدادات screen.
/// Replace the body with the real Figma design when ready.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'الإعدادات\nقريباً',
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
