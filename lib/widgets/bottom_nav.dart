import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/oya_theme.dart';

class OyaBottomNav extends StatelessWidget {
  const OyaBottomNav({super.key});

  int _locationToIndex(String location) {
    if (location.startsWith('/wallet')) return 1;
    if (location.startsWith('/partner')) return 2;
    if (location.startsWith('/profile')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _locationToIndex(location);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: OyaColors.subtle)),
        boxShadow: [
          BoxShadow(
            color: OyaColors.dark.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home', isActive: currentIndex == 0, onTap: () => context.go('/')),
              _NavItem(icon: Icons.account_balance_wallet_outlined, activeIcon: Icons.account_balance_wallet_rounded, label: 'Wallet', isActive: currentIndex == 1, onTap: () => context.go('/wallet')),
              _NavItem(icon: Icons.handshake_outlined, activeIcon: Icons.handshake_rounded, label: 'Partner', isActive: currentIndex == 2, onTap: () => context.go('/partner')),
              _NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Profile', isActive: currentIndex == 3, onTap: () => context.go('/profile')),
            ],
          ),
        ),
      ),
    );
  }
}

class ScaffoldWithOyaNav extends StatelessWidget {
  final Widget child;
  const ScaffoldWithOyaNav({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: child,
        bottomNavigationBar: const OyaBottomNav(),
      );
}

class _NavItem extends StatelessWidget {
  final IconData icon, activeIcon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({required this.icon, required this.activeIcon, required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: isActive ? OyaColors.primary.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(isActive ? activeIcon : icon, color: isActive ? OyaColors.primary : OyaColors.muted, size: 24),
              const SizedBox(height: 4),
              Text(label, style: TextStyle(fontSize: 10, fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, color: isActive ? OyaColors.primary : OyaColors.muted)),
            ],
          ),
        ),
      );
}
