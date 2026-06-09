import 'package:flutter/material.dart';
import '../../../core/core.dart';
import '../models/session_data.dart';
import 'session_status_icon.dart';
import 'stat_badge_column.dart';
import 'total_column.dart';

class SessionCard extends StatelessWidget {
  final SessionData session;
  const SessionCard({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header: inherits RTL → icon LEFT, title RIGHT ──────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status icon — leftmost (last in RTL Row)
                SessionStatusIcon(status: session.status),
                const SizedBox(width: 12),
                // Title + date — rightmost (first in RTL Row)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        session.name,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.cardTitle,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Force LTR only on the date string itself
                          Text(
                            session.date,
                            style: AppTextStyles.cardDate,
                            textDirection: TextDirection.ltr,
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.dateColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Divider(color: AppColors.divider, height: 1),
            const SizedBox(height: 14),

            // ── Stats: inherits RTL → الإجمالي RIGHT, قيد الانتظار LEFT ────
            IntrinsicHeight(
              child: Row(
                children: [
                  // الإجمالي — rightmost
                  Expanded(child: TotalColumn(session: session)),
                  VerticalDivider(
                      color: AppColors.divider, width: 1, thickness: 1),
                  // تم الإرسال — center
                  Expanded(
                    child: StatBadgeColumn(
                      label: 'تم الإرسال',
                      value: '${session.submitted}',
                      valueColor: AppColors.submittedGreen,
                      badgeBg: AppColors.submittedBadgeBg,
                      badgeBorder: AppColors.submittedBadgeBorder,
                    ),
                  ),
                  VerticalDivider(
                      color: AppColors.divider, width: 1, thickness: 1),
                  // قيد الانتظار — leftmost
                  Expanded(
                    child: StatBadgeColumn(
                      label: 'قيد الانتظار',
                      value: '${session.pending}',
                      valueColor: session.pending == 0
                          ? AppColors.completedGray
                          : AppColors.pendingOrange,
                      badgeBg: session.pending == 0
                          ? AppColors.completedIconBg
                          : AppColors.pendingBadgeBg,
                      badgeBorder: session.pending == 0
                          ? AppColors.completedIconBg
                          : AppColors.pendingBadgeBorder,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
