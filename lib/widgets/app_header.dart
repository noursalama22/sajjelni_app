import 'package:flutter/material.dart';
import '../core/core.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        // RTL inherited — but we use textDirection: ltr here so we can
        // manually place: cloud(left) ... name(center) ... icon(right)
        textDirection: TextDirection.ltr,
        children: [
          // ① Cloud — leftmost
          const Icon(Icons.cloud_outlined,
              color: AppColors.cloudIconColor, size: 28),
          const Spacer(),
          // ② Brand name — center
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('سجّلني', style: AppTextStyles.logoTitle),
              Text('تسجيل المستفيدين الميداني',
                  style: AppTextStyles.logoSubtitle),
            ],
          ),
          const SizedBox(width: 10),
          // ③ App icon — rightmost
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF1A56A0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.assignment_turned_in_outlined,
                color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }
}
