import 'package:flutter/material.dart';
import '../../core/core.dart';
import 'models/session_mock_data.dart';
import 'widgets/session_card.dart';

class SessionsScreen extends StatelessWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const _SectionHeader(label: 'اليوم', showDot: true),
              const SizedBox(height: 12),
              ...mockTodaySessions.map((s) => SessionCard(session: s)),
              const SizedBox(height: 20),
              const _SectionHeader(label: 'أمس', showDot: false),
              const SizedBox(height: 12),
              ...mockYesterdaySessions.map((s) => SessionCard(session: s)),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.fabBlue,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        icon: const Icon(Icons.add, size: 22),
        label: Text('جلسة جديدة', style: AppTextStyles.fabLabel),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  final bool showDot;
  const _SectionHeader({required this.label, required this.showDot});

  @override
  Widget build(BuildContext context) {
    // Inherits RTL: Row children go right→left
    // child[0] = label (rightmost), child[1] = dot (leftmost)
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Dot — leftmost in RTL (last child visually)
        if (showDot)
          Container(
            width: 9,
            height: 9,
            decoration: const BoxDecoration(
              color: AppColors.dotBlue,
              shape: BoxShape.circle,
            ),
          )
        else
          const SizedBox(width: 9),
        // Label — rightmost in RTL (first child visually)
        Text(label, style: AppTextStyles.sectionHeader),
      ],
    );
  }
}
