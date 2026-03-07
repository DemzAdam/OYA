import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/add_money_screen.dart';
import 'screens/become_partner_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/package_delivery_screen.dart';
import 'screens/ride_hailing_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/withdraw_screen.dart';
import 'widgets/bottom_nav.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter oyaRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/signup',
  routes: [
    GoRoute(path: '/signup', builder: (_, __) => const SignupScreen()),
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => ScaffoldWithOyaNav(child: child),
      routes: [
        GoRoute(path: '/', builder: (_, __) => const BecomePartnerScreen()),
        GoRoute(path: '/orders', builder: (_, __) => const OrdersScreen()),
        GoRoute(path: '/wallet', builder: (_, __) => const AddMoneyScreen()),
        GoRoute(path: '/withdraw', builder: (_, __) => const WithdrawScreen()),
        GoRoute(path: '/partner', builder: (_, __) => const BecomePartnerScreen()),
        GoRoute(path: '/favorites', builder: (_, __) => const FavoritesScreen()),
        GoRoute(path: '/package', builder: (_, __) => const PackageDeliveryScreen()),
        GoRoute(path: '/ride', builder: (_, __) => const RideHailingScreen()),
        GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
      ],
    ),
  ],
);
