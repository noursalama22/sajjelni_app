import 'package:flutter/material.dart';
import '../../../core/core.dart';
import '../models/session_data.dart';

/// Rounded square icon that reflects a session's sync status.
class SessionStatusIcon extends StatelessWidget {
  final SessionStatus status;

  const SessionStatusIcon({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (Color bg, Widget icon) = switch (status) {
      SessionStatus.syncing => (
          AppColors.iconBoxBlue,
          const Icon(Icons.sync, color: Color(0xFF3B82F6), size: 22),
        ),
      SessionStatus.error => (
          AppColors.iconBoxRed,
          const Icon(Icons.sync_problem, color: Color(0xFFEF4444), size: 22),
        ),
      SessionStatus.completed => (
          AppColors.completedIconBg,
          const Icon(Icons.check_circle, color: Color(0xFF6B7280), size: 22),
        ),
    };

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(child: icon),
    );
  }
}
