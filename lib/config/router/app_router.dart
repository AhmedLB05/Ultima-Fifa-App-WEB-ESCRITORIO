import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ultimate_kick_ahmedlb/preferences/user_preferences.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/initial_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/login_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/market_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/onboarding_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/profile_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/register_screen.dart';
import 'package:ultimate_kick_ahmedlb/presentation/screens/squad_screen.dart';

final appRouter = GoRouter(
  initialLocation: UserPreferences().onboardingVisto
      ? (UserPreferences().token.isNotEmpty ? '/squad' : '/')
      : '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => OnboardingScreen(),
    ),
    GoRoute(path: '/', builder: (context, state) => InitialScreen()),
    GoRoute(
      path: '/login',
      pageBuilder: (context, state) => _transicionLateral(state, LoginScreen()),
    ),
    GoRoute(
      path: '/register',
      pageBuilder: (context, state) =>
          _transicionLateral(state, RegisterScreen()),
    ),
    GoRoute(
      path: '/squad',
      pageBuilder: (context, state) =>
          _transicionDegradado(state, SquadScreen()),
    ),
    GoRoute(
      path: '/market',
      pageBuilder: (context, state) =>
          _transicionDegradado(state, MarketScreen()),
    ),
    GoRoute(
      path: '/profile',
      pageBuilder: (context, state) =>
          _transicionDegradado(state, ProfileScreen()),
    ),
  ],
);

CustomTransitionPage _transicionLateral(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: Duration(milliseconds: 400),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: animation.drive(
          Tween(
            begin: Offset(0.0, 1.0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeInOut)),
        ),
        child: child,
      );
    },
  );
}

CustomTransitionPage _transicionDegradado(GoRouterState state, Widget child) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
        child: child,
      );
    },
  );
}
