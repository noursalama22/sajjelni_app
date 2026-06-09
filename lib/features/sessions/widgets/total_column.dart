import 'package:flutter/material.dart';
import '../../../core/core.dart';
import '../models/session_data.dart';

/// "الإجمالي" column with optional Arabic prefix glyph.
class TotalColumn extends StatelessWidget {
  final SessionData session;

  const TotalColumn({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = session.status == SessionStatus.completed;
    final Color numColor =
        isCompleted ? AppColors.sectionLabel : AppColors.totalBlue;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isCompleted)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  session.total > 0 ? 'يـ' : 'تـ',
                  style: TextStyle(
                    fontSize: 11,
                    color: numColor.withOpacity(0.7),
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Text(
              '${session.total}',
              style: AppTextStyles.totalValue.copyWith(color: numColor),
            ),
            if (isCompleted)
              Padding(
                padding: const EdgeInsets.only(top: 2, right: 2),
                child: Text(
                  'ذ',
                  style: TextStyle(
                    fontSize: 11,
                    color: numColor.withOpacity(0.6),
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text('الإجمالي', style: AppTextStyles.statLabel, textAlign: TextAlign.center),
      ],
    );
  }
}
