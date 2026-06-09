import 'package:flutter/material.dart';
import '../../../core/core.dart';

/// Coloured rounded-badge + label column used in the session card stats row.
class StatBadgeColumn extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final Color badgeBg;
  final Color badgeBorder;

  const StatBadgeColumn({
    super.key,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.badgeBg,
    required this.badgeBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: badgeBorder),
          ),
          child: Text(
            value,
            style: AppTextStyles.statValue.copyWith(color: valueColor),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: AppTextStyles.statLabel, textAlign: TextAlign.center),
      ],
    );
  }
}
