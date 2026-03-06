import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/add_money_screen.dart';
import 'screens/become_partner_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/onboarding_screen.dart';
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
    GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => ScaffoldWithOyaNav(child: child),
      routes: [
        GoRoute(path: '/', builder: (context, state) => const BecomePartnerScreen()),
        GoRoute(path: '/wallet', builder: (context, state) => const AddMoneyScreen()),
        GoRoute(path: '/withdraw', builder: (context, state) => const WithdrawScreen()),
        GoRoute(path: '/partner', builder: (context, state) => const BecomePartnerScreen()),
        GoRoute(path: '/favorites', builder: (context, state) => const FavoritesScreen()),
        GoRoute(path: '/package', builder: (context, state) => const PackageDeliveryScreen()),
        GoRoute(path: '/ride', builder: (context, state) => const RideHailingScreen()),
        GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
      ],
    ),
  ],
);
