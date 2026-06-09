import 'package:flutter/material.dart';
import '../core/core.dart';
import '../features/sessions/sessions_screen.dart';
import '../features/statistics/statistics_screen.dart';
import '../features/settings/settings_screen.dart';
import '../widgets/app_header.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    SessionsScreen(),
    StatisticsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AppHeader(),
            Expanded(child: _screens[_currentIndex]),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            // Inherits RTL — first child = rightmost visually
            // RTL order: الجلسات(right) | الإحصائيات(center) | الإعدادات(left)
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                  icon: Icons.calendar_month_outlined,
                  label: 'الجلسات',
                  isActive: currentIndex == 0,
                  onTap: () => onTap(0)),
              _NavItem(
                  icon: Icons.bar_chart_outlined,
                  label: 'الإحصائيات',
                  isActive: currentIndex == 1,
                  onTap: () => onTap(1)),
              _NavItem(
                  icon: Icons.settings_outlined,
                  label: 'الإعدادات',
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  const _NavItem(
      {required this.icon,
      required this.label,
      required this.isActive,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.navActiveBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(icon, color: AppColors.navActiveIcon, size: 22),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Icon(icon, color: AppColors.dateColor, size: 22),
            ),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.navLabel(isActive: isActive)),
        ],
      ),
    );
  }
}
