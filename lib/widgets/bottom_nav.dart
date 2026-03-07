import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/notification_service.dart';

class OyaBottomNav extends StatelessWidget {
  const OyaBottomNav({super.key});

  int _locationToIndex(String location) {
    if (location.startsWith('/orders')) return 1;
    if (location.startsWith('/wallet') || location.startsWith('/withdraw')) return 2;
    if (location.startsWith('/settings') || location.startsWith('/partner') || location.startsWith('/profile')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _locationToIndex(location);
    final unread = context.watch<NotificationService>().unreadCount;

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
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                label: 'Home',
                isActive: currentIndex == 0,
                onTap: () => context.go('/'),
              ),
              _NavItem(
                icon: Icons.receipt_long_outlined,
                activeIcon: Icons.receipt_long_rounded,
                label: 'Orders',
                isActive: currentIndex == 1,
                onTap: () => context.go('/orders'),
              ),
              _NavItem(
                icon: Icons.account_balance_wallet_outlined,
                activeIcon: Icons.account_balance_wallet_rounded,
                label: 'Wallet',
                isActive: currentIndex == 2,
                onTap: () => context.go('/wallet'),
              ),
              _NavItem(
                icon: Icons.menu_rounded,
                activeIcon: Icons.menu_rounded,
                label: 'Menu',
                isActive: currentIndex == 3,
                badge: unread > 0 ? unread : null,
                onTap: () => context.go('/settings'),
              ),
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
  final int? badge;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badge,
  });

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
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(isActive ? activeIcon : icon,
                      color: isActive ? OyaColors.primary : OyaColors.muted, size: 24),
                  if (badge != null)
                    Positioned(
                      top: -4,
                      right: -6,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE05252),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text('$badge',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(label,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive ? OyaColors.primary : OyaColors.muted)),
            ],
          ),
        ),
      );
}
